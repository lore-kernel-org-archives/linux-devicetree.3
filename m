Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380314;
	b=Qot8aZUVTXEqythsjASyYretR+vLsQEh2OSILGbCin0g2pVIKoTE4A13Hnw+igltBZJN
	 Lbmi+HEhY5PpszP6o/xOkTa+Mg33PmbdAYn547lw5J8dCi1v1WoHpdxFexz8SDI9DKeNN
	 wcR4+Y2AdbTvBepAgSd2kH9y1wh9kICmHj8xsRtuFv2ED5og/srT3K8XS2W8g7ODxHU5R
	 A1HjDiFOwtalZu37cvbFd5+f3M3+GtdkCP4LWrWUS3lOhY2kY/R/cAUBhEH2dNm7a8lDv
	 AlNqU2aop5/dUMXIBGdu1DByHkzsUzR2nfpFVNWwxVPkWm3JGjXtu3k4HT/UwDA5Rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
	b=RbLPSV2Wx1gVfprQcO+yF56ihm4vqrnggpMPm9kN2+6o5r8WmqixV42tIzrh6v3PYSMs
	 BJEXCdFIWkG+74B1F4CzSsxiCxMGbJw1mZyL26cYwXM1hDt2gGBpw4gPTFHaAnJCU7/j+
	 4xRxN9kY12W+BTW61WT7/TL5EV10joHcqPUaVkqksB3EjnUcYuuwkF/RgO0/MUowQgb/g
	 8M/2Qw56BfMm3JGkKVZ+80vhntG1H2gd6UthqYwGHwOEeAVPWOgOS+DAfIJaocyyBDsH2
	 RFiWDkuH132WNEdPPouO2wgjQ1TQVPybN5O9gp1+ccdkCBAquyc8gUVqJG/vRfH9Wmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YrBFhT4q;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4A4606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YrBFhT4q
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso1001934eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380312; x=1796985112; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
        b=YrBFhT4qvET0YryTceVst2ZJDl8IKgURjHfkqWBS47wgWjuWPEhBf4j8pfK5PlOylp
         Jf23D2CuhCnoMrSRKYExyYjEsnvjZSRwqN2TFd8hcrcowcxhP21Yxq1a5Mpal7/9vBzt
         tHpRZqulq83DCi2apsQ5KGwSCmYncRoHMBaytILmmbibkKtOrEHRtzhP7kHxWxLZy/cL
         gAAfbMQv9Y62TskMN77hzKg6hcar784d7PMdnRB+VBds/dVv34GjRLEr7fISrkDOGrJ7
         iFXB0VFYLQLQsomm2LyANUMypl4sd2jThW9+WEwrjg8VhymEMj08Ak5lMibzuS2cLqkd
         g06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380312; x=1796985112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
        b=TZ5EKBuc0a4Pg7IZhG3bUVFzMgIrbWpA5oVJ3LNt+sx+OFBD3trYkVCPG2WufiaDYA
         Dj6ouklOu2SlOZxBd5mQ9UmGY5GaJzSLKI6ruNIBFoile63LmfZ4QhzhQoseDC6/m3yP
         qndthcTwlZqkxFVlR/qQl/Zt+ahyjPhAOPPOgWBBBrLAWYEnwrzno3cCitZXU6Xo0DYD
         aT9lmBV16qsgpoL9oeUqBndP8cmhj2SxA3ZeSfj9oJov9cX1L/JRw3wF9tZUKwDqHzEV
         6Qjy+EP3gTMokYCuORD4vpVW4CAjo6cqCAOY/mN7DPWK7LI4J0unH3QLDzdaEl2cNqTG
         P6Sg==
X-Forwarded-Encrypted: i=1; AL+hErH/bJAv8UF1Jnf2ufq804/uVC4nhNUV3KR3sowxJ+u7/74ENqfNIYIzrIqrNDzPgtH4fN5KP1jNAlIJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+tnN8bK9WLJCzw+joJS1ZwRgOJJ7sOgHEgG3DMDQSnKAVCcy2v
	Vn5lqKjmWDwO1tFXOTwnRhGrDjMRZ9TsLdUENkEEesGTrPfZu3V7oBq8sHrQ4cXgYQ==
X-Gm-Gg: AZFdTZcPBjlohdNTALBpJy5H4Akq/UQD3Z7FjMrnnZ9y4oA6NfUCEWIuPi6gnKtw+0/
	GkoXTeSnZE0goob9v8QfI5AVuUK4BiLaWRS7B0tJiTCO+vPJCB/OJESasbN9JnhSL6VpSMmG7ES
	qcjV/Mfx1bD2GpO1WJfTq2Un3TkhpS/d7mUZplUDR/1Sfu6Wzy7ep9oD0YesqA0ewUy9NDESIo0
	q+LCKQ/qdfsIKFSC+3fj6KItM1aoz8vLZcFrldt4l8iJstZ/yFdTpFdMKNuAXelYzjXRguIvIqf
	ESnnBso134E8puy5sgjx7RUPXoP+DYw2f7WpRrZbpuDZA5q/EItlpEMGwrm9s4amvdxHXWsYTnG
	Wv5Rru+A5HkFpvqO0PeeBhw5CKEbfVyShh/AYh0Y/ei6nNjJ4xLmWn5/P++N/qpB/Xr7lYQuGoi
	7v8EV3a4Qm5Xuea6hWQ3/K3NEluAQSSxCwZLGN/cBAsAMObrwhzQ+cMfvxYS5/loPfx/Q1rQ35t
	/r7WVy+z+2Ykibm8Ua5uMXdWTSHrfMmijv0sjYUHZ6YmN4cc4tPU+2WnxWRhxbi13TnhNQ5NY79
	tyDnnK0UX1woEOubWN2eQxZJHWPZVOdAjmGY+/uf
X-Received: by 2002:a05:7301:9c90:b0:376:b957:bfb with SMTP id 5a478bee46e88-3875218d7ecmr2485658eec.17.1796380312379;
        Fri, 04 Dec 2026 02:31:52 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:52 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:49 +0530
Subject: [PATCH v6 4/9] greybus: connection: Add
 greybus_data_rcvd_by_intf()
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-4-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3382; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=IDtlqLRmzDNGF/1ItdQFTmUnai/Fj3WsxyFamvmowGc=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZhZgVZ23OzauGouooB06VoWmH52UjVyN0P+
 Jrg28Bg1G2JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dKOVEADmYscU+nNizYrSI09dn1eYWQsoUirNr0t8ENDa6/QHSIIODQftlfvQN6uLWCP+mH6MqPm
 B3/ZYLRB9k8StS+CneNVeKW2iKJ1BRuauH62xs0lz59l0BKqThWo5wN3os0jjNCuwPQt4h/UO00
 qN1weiON3FvHOTrMmPCbBiAcJX5d1CHfoiKlXd3SOGbSSllHd1ClsYgXA/nLwUj73KMyzesdbFT
 3nw6QfZv+iAxGas0lHqVKUG1WJB9qxBr44pkiygf7bgVuH28A31QPP61d6k1JRrfNanDPnZDg7Y
 HNC730veJjjaWPO6uMhoruifB/gNCNx5QK2i5BwJ3g4uAMAU2svJADE6GBMAXq/ScG6sryd9MAi
 vGzU1uMVWnGEkJVyL6zH4K9lYXtC5y/KELGMSDGPew7poane0U7DK478v2r7/VAbMQqMaCAYQMx
 7yW25mJVQlGuaUPfl3DQUtuQHg6imRlb1J5uyt5KN4tQRN3HfJD3yhszUQ3nyz9K2tkJZ2I+Ugd
 Jxd6bGH5pUS/8MqGyNOMVwU1GV3dz3vQ3eb6OgOlmF/YMAGt8Mmno56JuE06FDBfv6GPuk0UYWN
 Q8QWtxdSlopJzaOM7m9zkddpfUr56Ii7fa7dDUQTsR82SQvy+8LHdPdOYkc6eCPandbUwmFo+eb
 XBH3tTcD73IWzcQ==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

greybus_data_rcvd() finds the receiving connection by its host-side
CPort id. A host driver such as a software SVC sees only the remote end
of a connection, the interface id and the interface CPort id, and cannot
deliver data that way.

Add greybus_data_rcvd_by_intf(), which looks the connection up by
interface id and interface CPort id and passes the data to it.
It returns -EINVAL if no such connection exists. The first user is the
gb-softsvc driver, added later in this series.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/connection.c       | 47 ++++++++++++++++++++++++++++++++++++++
 include/linux/greybus/connection.h |  2 ++
 2 files changed, 49 insertions(+)

diff --git a/drivers/greybus/connection.c b/drivers/greybus/connection.c
index bd04485decb3..ce8646299ce8 100644
--- a/drivers/greybus/connection.c
+++ b/drivers/greybus/connection.c
@@ -69,6 +69,32 @@ gb_connection_hd_find(struct gb_host_device *hd, u16 cport_id)
 	return connection;
 }
 
+/*
+ * Returns a reference-counted pointer to the connection if found.
+ */
+static struct gb_connection *
+gb_connection_hd_find_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport)
+{
+	struct gb_connection *connection;
+	unsigned long flags;
+
+	spin_lock_irqsave(&gb_connections_lock, flags);
+	list_for_each_entry(connection, &hd->connections, hd_links) {
+		if (connection->intf &&
+		    connection->intf->interface_id == intf_id &&
+		    connection->intf_cport_id == intf_cport) {
+			gb_connection_get(connection);
+			goto found;
+		}
+	}
+	connection = NULL;
+found:
+	spin_unlock_irqrestore(&gb_connections_lock, flags);
+
+	return connection;
+}
+
 /*
  * Callback from the host driver to let us know that data has been
  * received on the bundle.
@@ -91,6 +117,27 @@ void greybus_data_rcvd(struct gb_host_device *hd, u16 cport_id,
 }
 EXPORT_SYMBOL_GPL(greybus_data_rcvd);
 
+/*
+ * Callback from a host driver that only knows the remote end of a connection
+ * (interface id and interface CPort id), such as a software SVC.
+ */
+int greybus_data_rcvd_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport, u8 *data, size_t length)
+{
+	struct gb_connection *connection;
+
+	trace_gb_hd_in(hd);
+
+	connection = gb_connection_hd_find_by_intf(hd, intf_id, intf_cport);
+	if (!connection)
+		return -EINVAL;
+	gb_connection_recv(connection, data, length);
+	gb_connection_put(connection);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(greybus_data_rcvd_by_intf);
+
 static void gb_connection_kref_release(struct kref *kref)
 {
 	struct gb_connection *connection;
diff --git a/include/linux/greybus/connection.h b/include/linux/greybus/connection.h
index d59b7fc1de3e..e8be67a936a6 100644
--- a/include/linux/greybus/connection.h
+++ b/include/linux/greybus/connection.h
@@ -92,6 +92,8 @@ void gb_connection_mode_switch_complete(struct gb_connection *connection);
 
 void greybus_data_rcvd(struct gb_host_device *hd, u16 cport_id,
 		       u8 *data, size_t length);
+int greybus_data_rcvd_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport, u8 *data, size_t length);
 
 void gb_connection_latency_tag_enable(struct gb_connection *connection);
 void gb_connection_latency_tag_disable(struct gb_connection *connection);

-- 
2.56.1

