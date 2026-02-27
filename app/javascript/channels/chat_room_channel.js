import consumer from "./consumer"

const chatContainer = document.getElementById("chat-room")

if (chatContainer) {
  const roomId = chatContainer.dataset.roomId
  const userName = chatContainer.dataset.userName

  const subscription = consumer.subscriptions.create(
    { channel: "ChatRoomChannel", room_id: roomId },
    {
      received(data) {
        if (data.type === "message") {
          const messages = document.getElementById("chat-messages")
          messages.insertAdjacentHTML("beforeend", data.html)
          messages.scrollTop = messages.scrollHeight

          if (data.message_id) {
            fetch(`/chat_rooms/${roomId}/chat_messages/${data.message_id}/read`, {
              method: "POST",
              headers: {
                "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content
              }
            })
          }
        }

        if (data.type === "typing" && data.user_name && data.user_name !== userName) {
          const typing = document.getElementById("typing-indicator")
          typing.textContent = `${data.user_name} is typing...`
          clearTimeout(window.__typingTimeout)
          window.__typingTimeout = setTimeout(() => {
            typing.textContent = ""
          }, 1500)
        }
      }
    }
  )

  const input = document.getElementById("chat-message-input")
  if (input) {
    let typingTimeout
    input.addEventListener("input", () => {
      clearTimeout(typingTimeout)
      subscription.perform("typing", { room_id: roomId, user_name: userName })
      typingTimeout = setTimeout(() => {}, 1000)
    })
  }
}
