Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=0huvIJoY+H48neR2I1VEsm84MLH03ZPd+RFOHxeGW/FxSNQ+d9PIc9WNFSxwhvqsauMe
	 zPCEJEnWRs6H/Hf37oTnB1BcpYwyjblGPmWaP1qCsT5Jq0msT4cEdwWEEbeSyIuU0/oDz
	 VKBZf81Tp9PRNywVL5K4BN6r35Z2E0gQxPospiBqNzARHEHbGxgpoMBGSFN/OHP5D70ZQ
	 owgo5XEaCdDeFf0Zv6TghufAQi6bUxgExd8erBC0FXLV3tH12AR/H0ex2jiD2CwcV8+e1
	 z0dLIJ2Tma53VWpYpoIlkBlAViq0IVl9ne3J/VHfDlvfJ1+qvlXXqq/D4t5DYHEqJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=DeX9NWoImlqQYQVtXDnbOI46wFC7kZIe41T7//C9LJPAAIJJswyXXtP23wNpFXPVPX97
	 ETlRtmeyZxGNrFPT1x45c6FFTe2YFhbHKB3cggteszPwcVg4i5tZHddP+n28oK8V/K1aB
	 CY7UGwBF/eU1EBd3JdyJQWJxXZ+cVsrcghWF7W6O2+jwLARfVUseNFgsB0sfNgoj4lYJb
	 /9QA83SAAY0OLyjpql+LGv8iIKLZBa5ycjyfNGhheVC2dyIt8ZmrM+wIzP2oQm7gSBPg4
	 L1UOApmNnhkilk/15rclv5bvXpOgqNqNrvEsxQBjcA+pV3v0ain2ITT75h8T8quXHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9474660A262B
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9474660A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso18073315e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071465; x=1797676265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=xG2hVk6QUjlrF0UsLp7KDXKmHzUJCOSPPc230s+nhYARppmdpsPYolSsimiCc4gIdv
         2dRrNyB4uOvY/drYuvZu6iiN3qOQjdZOmQOkRGLgrG7AwwRMR+0+pTnJcwWngzs24Ccs
         1217rKe8+5MfuyTLQHh1AOPbFnaCYDx0JKsNItNTrpDyQQd5dWoA/B9Fxek4FQFajPWa
         m19nJ7n4Yklz50z1Th5mDD3Hy5toK6bDUf1j8lwLDq9370mR9f0OALIMPCdhJn1gqJTM
         V6f+3b2OwsF2LTcQuuP55TXNPLl73RdZiozvwEBdKYGiZiIo/j1Lzv6YDZXcO6lPN51A
         t+jA==
X-Forwarded-Encrypted: i=1; AL+hErHbFAW258Z+WGQqJo4V1V6AjiPwA1jMyOthWhAjhkFO6tNQsGmPNs8Bxt+dIZj/75PYv3H3cq+cULqB@vger.kernel.org
X-Gm-Message-State: APuU4Z/wv6P9Vxxm+uHg5jymi4VoLbRE9T/iZekdSohpBVXCGf5KrBbB
	DV70/DYuvy8yy9SEJ3t2hoxLAJQ8tRJ6ZnApn64ExaVwQFGnOTr57HN0
X-Gm-Gg: AZFdTZcp7WMR/hCHnEcIqeClAJIzXw6GFxdBre5KeD3z/llTTRQBsV0xc/TSAqX9lOW
	z2yGyBBWk0mK5sE8eyOPCCSXjT9xchYpfvosTJgEIInvcEExnCwGTlFSRu/TY65BDB8QoD44ZVo
	qHyhtdF+DBiqxj2nOWs0/hMkDjiqiP5e1HiFgn1GRVvVqAcCPGhlYFIxjq6lliIoVDL+lO5i5lg
	/3Hwmv91ESW6NojRKYPALFTCdO18bKUFbfbh3mfND4OIxfyswLzHnISE83ERfeQNPzl2W/sSWHA
	rJm4tciLPH+LpNq1lku8Sx5au/duFtMJNAE2zCX9RVJ/C2ahqyPZElO7ky5yGuCFxeEMmBPdMml
	2BlQAUkCiJtK2JILyYevpSg7XNWmAsjAKuQe+bFVv1mVzfU3j7A4zYnoD0Q+YPPBHvwoZkM0dLr
	2z2DDBAdZmlArTufKjBS39kbgLSDtgLxWJrJ+XSpbhS+tuwiEUn+pnitHzSTN2WDb35+0L7HdLV
	Um9uZQgEVwSWo1z7HO9yrDPyMy5hfOOCkDM88IICl+Tqfa8T6BABDT4W1dLCR6vvKnNdmIHHJV1
	CqMrtRPnk67QuOytg9JSOT6sIk/xsIp2Xp1rI6N6Rd8LSPyPWJsfafo33OrMXipWXAF9kqlvOJr
	3+df/hgwCVFDUo2+3nIHyFS73
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr15178765e9.1.1797071464954;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sat, 12 Dec 2026 10:30:52 +0000
Message-ID: <20261212103055.170862-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

