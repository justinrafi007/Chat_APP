package com.example.chat.websocket;

import javax.websocket.*;
import javax.websocket.server.ServerEndpoint;
import java.util.*;
import java.text.SimpleDateFormat;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArraySet;

@ServerEndpoint("/chat")
public class ChatEndpoint {
    private static final Set<Session> sessions = new CopyOnWriteArraySet<>();
    private static final Map<Session, String> userMap = new ConcurrentHashMap<>();
    private static final List<String> badWords = Arrays.asList("badword", "darn", "heck"); // Expand as needed

    @OnOpen
    public void onOpen(Session session) {
        sessions.add(session);
        broadcastUserCount();
    }

    @OnClose
    public void onClose(Session session) {
        String user = userMap.get(session);
        sessions.remove(session);
        userMap.remove(session);
        if(user != null) {
            broadcastSystemMessage(user + " has left the chat.");
        }
        broadcastUserCount();
    }

    @OnMessage
    public void onMessage(String message, Session session) {
        if (message == null || message.trim().isEmpty()) return;

        // Typing indicator
        if (message.endsWith("is typing...")) {
            broadcastTyping(message, session);
            return;
        }

        // System message, don't broadcast as chat
        if (message.startsWith("[SYS]")) return;

        // Extract username
        String username = userMap.get(session);
        if (message.contains(":")) {
            username = message.substring(0, message.indexOf(":")).trim();
            if(!userMap.containsKey(session) || userMap.get(session)==null) {
                // First message from this user
                userMap.put(session, username);
                broadcastSystemMessage(username + " has joined the chat.");
            } else {
                userMap.put(session, username);
            }
        }

        // Profanity filter
        String filteredMsg = filterProfanity(message);

        // Timestamp
        String timestamp = "[" + new SimpleDateFormat("HH:mm:ss").format(new Date()) + "] ";

        // Broadcast chat message
        broadcast(timestamp + filteredMsg);
    }

    private void broadcastUserCount() {
        broadcast("*** " + sessions.size() + " user(s) online ***");
    }

    private void broadcastSystemMessage(String msg) {
        broadcast("[SYS] " + msg);
    }

    private void broadcastTyping(String msg, Session sender) {
        for (Session s : sessions) {
            if (s.isOpen() && !s.equals(sender)) {
                s.getAsyncRemote().sendText(msg);
            }
        }
    }

    private String filterProfanity(String message) {
        String result = message;
        for(String word : badWords) {
            result = result.replaceAll("(?i)\\b" + word + "\\b", "****");
        }
        return result;
    }

    private void broadcast(String message) {
        for (Session s : sessions) {
            if (s.isOpen()) {
                s.getAsyncRemote().sendText(message);
            }
        }
    }
}