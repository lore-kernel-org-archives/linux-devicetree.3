Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352813;
	b=n3R/gcN4y/Zr5OB6WEBXKc0EytHBSQHHio2lK0nAqLCEUkw2GIH1ERJY1KU7dtl03AW7
	 24v4ktKah1oR3TguBHaxHt8YcwcDobIcqoSdZV1Gl3HK993bmZseqZCnIZLJPRKL2a7XD
	 q1F6ChSeGeAFGCxmsOofRSct+rQK3ChLmrvHZP01XriirSsGqNRdwCaiRjPugx2NYdSYr
	 vJjiij1IXRGC6OzM2D8CJcDshAI3PcB4nSTMT5vyBif0fGb1JUbHUTKpRIlojzYVy83Qt
	 TjzYqCOTKnPmmNw5GFD6yI3CjbZZSEvUK5Jl6i6R8TxOrnpXR9dB39kxWNyRBhEK9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
	b=AE846XTMS1/Jb6wAykeEIPATPSr7u50pG1Ico8aSXqfJSXe3LM4kGt1Ae0ghwZ6sG77j
	 C+cyNfbEP7NyfRGmCUk8DyIPGZOV8ONPeC0j6KNrcblG1BTZg257x1DNXn8B6+yW/mQyW
	 MWnj73XmSojol2SdHTk81TgIAPvuED20CvhPoN9mJolYjnZruZNgGwv9a1tv06u4FZUY+
	 IkRKiugEuNWdJko7MJipg/xHlaVHEMJLMSzMSNX4mu51TCnz7BSYga1V67Y5Zqp7wKS6f
	 qEzCQLv7eBd8ukt+wr9i0Ovc99fMWBvpX3SFOdwZwRwNHAtvSwQF2w9WEKdfN9bVMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UaBycRn2;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA96606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 02:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UaBycRn2
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2f59de176so398885b3a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 18:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352812; x=1796957612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
        b=UaBycRn2pq3wvGCXoCulHFzNS6JAFPTUeeqZ4iS842QxNV1jT1o5CIzGINHELK7hTZ
         yCdb3YjAa/NID2CZfCCqOl0Cliy0kuW7mhx39kgbfG4UIEUqu6haFn/OLxDjdWLBF+MB
         vcPnDccMvRnEIH55RFgrIP46O3VNgJSKBM2nY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352812; x=1796957612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
        b=I7PZIla0wAOchTdOjVBAeZAVHMie0VyurDzczw/VAyoqw2U2P/bbNzxalCKFUNv3sO
         ONZvQP9089F6Nr7ImV5H4iOXrB7IJLlCT3jxxA8UBoa0SWZFaQczm63l2fZYcMM0qmKm
         2VDocfIyZDQUmcu2YcSupABOlGsuJ2/3/0wSeDHLEjXX+9icy56aHtJ7AD40zi6wvi8U
         nF7GOSy+a8TZLNnugT2nqxoBg37+7b4OaQW20H2YCbX7iB+6dx+sLIst2HQar3/9HGR8
         sTLLSm+BmCtayASp4FyZ4tuS5BtcxCGTY33/f8qTGlcF3Zf2QOCZtRfOnckQzkMUgde5
         rjLQ==
X-Forwarded-Encrypted: i=1; AL+hErG9nBZc/88N3bplTouRUA/wYtjZB8F1v2i21/BlXK1gV4rEJEc9PA5wOdj/6PMEXGxvzB1zMDWlycDE@vger.kernel.org
X-Gm-Message-State: APuU4Z/GalgI7KcarmHgnkX+fuM5CSQe82P/FhYHlEWkJZ427v0Nn/Ub
	X22g45N6jCeUeumoVQUKDiWsyfMZa1AArut3344XKeHG8VzFo26gI2u0r/Q8ac0d9Q==
X-Gm-Gg: AZFdTZe1S5elQk79H96vRpCiNeDhOPPTjmiTIC3BtDMkILydpe2ylK5o0e6InKqITM8
	dwkf8F3kD+qOO4MQrxwJtXLnkJXE4oCvXEVbV3doOagjV8hZxhj7if65Hjir9heHDhGBX6cX2s9
	+cmqVNKUZw5x/w5veZdf13gkINqpdeaL3lNX3sPilu/TYRfST++d/+rhHMRU3oRkDft88kyP4KV
	145PcOc6K+6qEX29ojt7lnohyoZuUKKXpnEvE7rYQYvLhLWuy6wIUNCB8ZhwmAPxaSIlJ7HPPNV
	ys4VJT0suk04nRCxVdQc6i1ssjBYCgkH4SObVMGwtzd6dN177dLjQMZbO3YdiLargOWjxUIgpvG
	6JH7KqTK9Jbf3ogE/z5a4K9znfKdBbfHuKrWUJuvgZ0qkMRzBEulWrk+5tA+zNaOv3i63hij/JW
	3KOdbSX1haOs72Pb+s8mM+iyh0yN/OeRvMX8X8zaKXNsDJNjpF+g+6F7NWdTp2wNpyjyQsZbzgh
	qKiNEmLsopC5CnRHZofC3g/9yRe0YGL2EOfWiHei9G1nQW5A+V9gNJYBy3HN/q18vfWUF8QGA9z
	25PCnvFuvLrVu87xzOBf60U1UzbUXrPTBv9lasvjkiAHN2leNnMKMttmhVg=
X-Received: by 2002:a17:90b:5242:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b5e0697a0fmr515079a91.45.1796352812278;
        Thu, 03 Dec 2026 18:53:32 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de13391da3sm529578b3a.43.2026.12.03.18.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:31 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Johan Hovold <johan@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH 4/4] usb: of: Check compatible string of device node
Date: Fri,  4 Dec 2026 10:52:42 +0800
Message-ID: <20261204025243.807657-5-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204025243.807657-1-wenst@chromium.org>
References: <20261204025243.807657-1-wenst@chromium.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently the USB core finds and associates a device node for a USB
device solely based on the USB hub's downstream port number. There is
no check if the compatible string is a USB one, or if it matches the
vendor and product ID from the USB descriptor.

Check the compatible string of each new USB device and warn if there
is a mismatch. This is done immediately after the USB device IDs are
announced. This should help folks working with onboard USB devices trying
to figure out power sequencing races due to incorrect port assignments.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/core/hub.c |  3 +++
 drivers/usb/core/of.c  | 46 ++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/core/usb.h |  8 ++++++++
 3 files changed, 57 insertions(+)

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index ceb57009af07..bb89fb86daf5 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -2666,6 +2666,9 @@ int usb_new_device(struct usb_device *udev)
 	/* Announce the device identity */
 	announce_device_ids(udev);
 
+	/* Check if associated device node is compatible */
+	usb_of_check_device_compatible(udev);
+
 	/* Tell the runtime-PM framework the device is active */
 	pm_runtime_set_active(&udev->dev);
 	pm_runtime_get_noresume(&udev->dev);
diff --git a/drivers/usb/core/of.c b/drivers/usb/core/of.c
index 47e5428fc8d4..5e10841eb093 100644
--- a/drivers/usb/core/of.c
+++ b/drivers/usb/core/of.c
@@ -7,12 +7,19 @@
  * Copyright (C) 2017 Johan Hovold <johan@kernel.org>
  */
 
+#include <linux/dev_printk.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
+#include <linux/sprintf.h>
+#include <linux/types.h>
 #include <linux/usb.h>
 #include <linux/usb/hcd.h>
 #include <linux/usb/of.h>
 
+#include <asm/byteorder.h>
+
+#include "usb.h"
+
 static int usb_of_find_raw_port(struct usb_device *hub, int port1)
 {
 	if (!hub->parent)
@@ -211,3 +218,42 @@ usb_of_get_interface_node(struct usb_device *udev, u8 config, u8 ifnum)
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(usb_of_get_interface_node);
+
+/**
+ * usb_of_check_device_compatible() - check USB device node compatible string
+ * @udev: USB device
+ *
+ * Check if the device node associated with @udev has the correct compatible.
+ */
+void usb_of_check_device_compatible(struct usb_device *udev)
+{
+	struct device_node *np = udev->dev.of_node;
+	u16 vid, pid;
+	char buf[20];
+
+	/* root hubs use the host controller's node and don't have USB compatibles */
+	if (!udev->parent)
+		return;
+
+	if (!np)
+		return;
+
+	/* compatible string is not required */
+	if (!of_property_present(np, "compatible"))
+		return;
+
+	vid = le16_to_cpu(udev->descriptor.idVendor);
+	pid = le16_to_cpu(udev->descriptor.idProduct);
+
+	snprintf(buf, sizeof(buf), "usb%x,%x", vid, pid);
+	if (of_device_is_compatible(np, buf))
+		return;
+
+	/* binding says leading zeros must be suppressed, but some made it in. */
+	snprintf(buf, sizeof(buf), "usb%04x,%04x", vid, pid);
+	if (of_device_is_compatible(np, buf))
+		return;
+
+	dev_warn(&udev->dev, "%pOF: compatible string does not match expected usb%x,%x\n",
+		 np, vid, pid);
+}
diff --git a/drivers/usb/core/usb.h b/drivers/usb/core/usb.h
index 0601460c0e72..68554432c516 100644
--- a/drivers/usb/core/usb.h
+++ b/drivers/usb/core/usb.h
@@ -218,3 +218,11 @@ static inline void usb_acpi_unregister(void) { };
 static inline int usb_acpi_port_prr_reset(struct usb_device *hdev,
 					  int port1) { return -ENODEV; }
 #endif
+
+#ifdef CONFIG_OF
+void usb_of_check_device_compatible(struct usb_device *udev);
+#else
+static inline void usb_of_check_device_compatible(struct usb_device *udev)
+{
+}
+#endif
-- 
2.56.1.915.g69d5ec7298-goog

