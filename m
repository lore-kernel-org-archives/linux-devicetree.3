Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738015;
	b=E6lk/VLlql17GdNcJbn6HwLVQQDjWJ8oOi1lFkpoHFfyDCdRGnnu6tAaMh+2NxpGsd8K
	 j0u/ydLJ2QEB0o87t2uPyitMLcDk231jrib7hZLzyuk2rrdymPx9tG9AtIXr1gdU/vPqg
	 oEiU0x7zpeigzzdYrQtfPPF3Rqtehzb8fP0B0NlD7pC1Yld9QJkTakXntpkcMDFWgBW2P
	 s9lERrFc8aJIC+NssCMpN0NiJm9MBLLpg7NwXAx3GS/yuwLs8Lc/6BjZ3uJlSF1qytRf7
	 WpKXYKcmS8aBgn4W12kPL6pVyFy+DVchcxfOJKSmTodnp9XJQOFnHSMdPjWh0K6rJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=QC0APeL5JtzM58rLFj5J1kPsX711S765Hc9nK8iiMXtu8Ka5YL2yLd/+W+bFTZtKPK61
	 YyExGlJF+rL6zRJqVqxQS69ZLl19vqaSmRuZOCwiky8TFVdvPJ/SOGjnjSZtX7mO7JbY9
	 LjzQwBQ+604pfceGNI5sJYoWM4Ive2lv/Z9cVknsldB2MiR/7Lj3xgGxrf6Wn7+07Qumh
	 OQcmtDf9Mn2xkRFnVYCNmjgEBh4g9rZYAqV720XP1ftTBhvtqce+C38uUZxQf2yAtMLhu
	 SPkkReTnn7jw/sssIDXh77Jc9ZLkPotC8/QQxV8P+P964ReFP++Xbkn8vVM4geEP4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ru8AukLc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E129606A689
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E129606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ru8AukLc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso46282125e9.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796738014; x=1797342814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=ru8AukLcfMqtSj486Bk15PQaOV0KBkRZioH0c4G9yKytvIi5QRPBKyCnQRD6NFmv0h
         G4V1uzHg8ZdS+iMRgrFBCGFFw0T0WKhD3n/tdzOQxFl5ujtLKlrDz5cihBbRkkrDd3ec
         PnnvWoUQl5tFhs2QFWfWtP9P1TaWUQ/qWC+ilztMXyLxW3pMYX5Sh4NFilBMoy60neFf
         JZyXZdzM1Rhie3P/825HsJf7x1HmC6JJnMeYYCK/MvLerz1RlpnPFJzMntkqwySt1TEg
         NKT2bdkQA8cVBWALyPZsZPT+1l0OZNQitUBfZgVpaxnIGrGzp6A05YdlTgVjOvDyrWl3
         Ra6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738014; x=1797342814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=iTw9+QatQMfxjLMjNX6WIhWuAZn0KFdBYfaAEPww2K3FaPigc4vcxtGjtQWxTXKFFq
         QZ6dGobOp3b9JY609d4fVEUI1PcNFWRW0ovHhELYNmB0D3UdU9hq99Rj3S1Sz327DFbr
         buQWP9qmr2QkI5bMw9cuM6QUC34UCzUOugbXdunXjMCaG+3A4FJUY/It8A5cU2DHYqoR
         wZJ4bpaUAFXeZv1o2xCQj4RYA2OVVEjbs2e9APSmqfS+F9N7i61zxdOZbY4qXRtDMd05
         0FwTlhDYUQG7txx+e1HgpXSHwllwoPwYiwQQyM1a8dxZGQw/dyOgm9Bw9/83Fq7XyRob
         t8oA==
X-Forwarded-Encrypted: i=1; AL+hErHYGMOV7HKKvRGkWoCE9wCC58nKVCeResh2U0MVjy+lv3/YuHnz84L9Jiqq/ruuxW2EwjKbIo+gqH8h@vger.kernel.org
X-Gm-Message-State: APuU4Z//5Jv2/ZALIAkctSttZ/eO75XK4lND4BdlEzLvz9IQi92HCsLi
	L/+k+fPdtXw1V4uN+uLPz16sbbCg0BjAKn0Fy7EqhnDtPvmICR6F/CXQDcqwOlEh1Xg=
X-Gm-Gg: AZFdTZd3WjGnCqqWxmfQvuC7TLIiKvDx4XPvx5GvAvVjSJJ4VJf2FkE0mlEu4kyWOCB
	DLQwhCBorNTmaFzacgprej001oQyggTAC6A9eVYOxO0foc/ls4z0F+Tc0NUUI7Z5dbnbAOfXtd6
	WgfzsBt16zxPVnip03lYSE55yGD3BUGALtAtwYX6Mk+4WFzthwZCPXbg7eFACh4c9nBi5cGKWTA
	QsEkh65vew0OeyArr+ung7clddYLhs2jaDs/DUjjtwTC7xXjQQfakdkEMxbuqd7oGOtdtt5LInC
	afnjQfRN9M+Sp2FBltgyjpy+eXXoxVxYX/vKEaZrC0uQGOdqaJGJdtnIGXOJz14rAgQrAQuroJA
	d7qUEsZiFwTnmjbRcHw7qLcD0hTT3UZz7wK3QwEbV+VC9OiwW2YrrNLRMWUvvrCM47NS96qjhaL
	m/b2YirxwbMUMxB8pH2MqvkO8x5qsIvoyjQ/vtjLnviJqg214qiRrsGN0rSE1ysAOYlg1Ms1JmG
	vVc4jbWbF/PO6LAuV+wjXfl20842dfW6HATE/ILxvj+NmoQulfyF4MgAb9XhZwJ3n9t8OqqzaZh
	S/dX2ERd3XBheu483tbdTaXqTB+UEVXwD9BBkVrheNRWJIdFX7lwnk18ZBM2Px5EBgMyndx0Eaq
	uoGlU8fVxfw==
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr298537365e9.32.1796738014027;
        Tue, 08 Dec 2026 05:53:34 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm82158535e9.10.2026.12.08.05.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:33 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v3 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Tue,  8 Dec 2026 14:53:06 +0100
Message-ID: <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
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

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3

