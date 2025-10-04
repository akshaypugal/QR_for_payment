let imgBox = document.getElementById("imgBox");
let qrtext = document.getElementById("qrtext");
let qrImage = document.getElementById("qrImage");

const generate = () => {
    if (qrtext.value.length > 0) {
        // Construct the QR code URL using the entered text
        qrImage.src = "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=" + encodeURIComponent(qrtext.value);
        
        // Display the image box
        imgBox.classList.add("show-img");

        // Check if downloadQRCode should be called
        if (qrtext.value.length > 0) {
            downloadQRCode();
        }

    } else {
        // If no text is entered, add an "error" class to the input for styling
        qrtext.classList.add("error");

        // Remove the "error" class after 1 second using setTimeout
        setTimeout(() => {
            qrtext.classList.remove("error");
        }, 1000);
    }
};












