Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896653;
	b=Z6ltmzDKDEaRrS7XwWtcc2uj7AvtBzbEL9LLnrTEvvCZ4rOChTZXLw36Czu1Tcuok2PM
	 t/t8N3nGY+FZBinS4zONILAunlFSv9DfTd9lxq/scmBnZ7t9eIm/09h6FuQkxdSg0eAMe
	 HgNZ2uEB8h6FTfc3kTP7HXxVVqzaxnpqkjfLOw8wnX83ryxR3gr5yFqSVgCe9hbSXX5vX
	 rdi9zCyboQwW/9rBn+PVZrTMadsQb8yCm0MLMcAgTTpqTWiEbSFlCwcVwGc/EmqZVvaaG
	 VuYEKQp0DNyWJnZP2C/uRZ3h5YvDQ4p2csRC/3VG46/XwdX3i5oWLY8CqlGHA4LVDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
	b=uT2lPDwpA3vYMkT9ouiOG0mMki9s3g9ejAQZ5b7Yvk4YEt7om2PR9hhl4+FlQswfDsso
	 /+w+LyjPULf4WnAaAAMscrMVp7wkyVHZ82Q8kdNmpS0nPBP0Tf0ExPts4yee08q6NYqK+
	 T5iqv4ih2c7kSbGCpgD058fOZF2KkZZFF0huY6d778shpR5lJ1cWQHjMf0ASm3KoChsvb
	 WVUvVMBbQeRit76yhZjoyiknFbvpMjZnLJEAEVIgpynU43NFYySeyOHvrbC5/mdGtXf+B
	 uh+pXPIbnWt9ZxUYb3g+kn5+ezoBbQFrXsNGkqJpwnu2PPZh2b4sjZBOsX5mQMOxRCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2sVc4cE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD5C606A695
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD5C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2sVc4cE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf55591906so470965e9.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896652; x=1799501452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
        b=h2sVc4cE9fzlnMBegWa/orgJdl+xPjYky8pC5luFhIJkiWDy6IWbV+ZfioNMTbcYFc
         MgbRppMew7W0ErT+1aHHVvk1iiZR5lZWttBLwvk8fstcd5xK9OlpFrjlV7jioHRrdZOg
         cqFD33+Q8DoyxJbOHgSH2YuI1DgiFj1SkZG2lp8m6rdVhHo7shDmGYTni0Lx0iDCeCLg
         LgIhXSlDrPwsIhfuQ6NQvwbA1Cwer1YjO5+EeVqwSkbBUU7RJj7mtHNBM5obZMbl2mvm
         0OihypSKNNoGkCEgt6M9Ib/PTllPf84X0Gb4Y5fQNpUNkXmB/p6Fl71ANlWRzu22Eypd
         NT+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896652; x=1799501452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkYfQd0jtIy75H8JxmP6qxCwyWIxL2uoNkrShbMxp1s=;
        b=EiqfSuurelRe6fZCmY4DigQPg4OJdJAd9/rwCUbpNFxuUb71X47B5X8zhBhPFHKJbE
         Kq+FdAgcKtM1xEBsdX2qQofIvdmgWqrANo0x3KaLflcvzYnxvEFzhR2O0+8A2TW7t7qm
         /zXlrLWOBfJeC7db0KBvAINs0pUM3Fs5vZYcze7SlXFFLBLbGl43q8B+4LMa63g5uU1Y
         rEv48PI2xXNr7wqqVH+fyMzxEu9Dx8hbHybEHbEg+IZyUCL5EoGtRyUUPe0KScMNaIU0
         1zLVAzbUED3CE6wUZz81nNtn38DE2C+r7VVb2ebps7TwH1+FVt0JGbTuS7RZkIZX04Vk
         fKZQ==
X-Forwarded-Encrypted: i=1; AL+hErEzlldUisJ9lEgwivAsfuXZ+DNdyeGlELAuHsYs9oxWbVXjKQq4swksDi9rmPqJeL89TgVKxxHP+E//@vger.kernel.org
X-Gm-Message-State: AB4q+uHe50Ocmk4YK7GlNSUOqPqv+AGJMimnIYXCeC5EvvtKWwwVnVG4
	BMLLG3P3UMKmqlv3+p9nzQiSWxGiv393zK7lVHZNKOEhM7VfjEdP4ue7
X-Gm-Gg: AZFdTZfQs6F4OYt5h9z6qAov9QBHjJEO/q87lOW0JYtU7szoIMuq5poHY3v2UXCSaEI
	s4/55fIVWcarNAOPXAWb8iHmHinvxyCA2pY84zMl84ekh0XF6yaiQoqNOc1Ag0KrPSkmB5MVQ61
	XG97WQ0sZkkNkkmxXOPOCXo+ejuPE7e6NazTNG7ONPcJH5M6+eK3s/6YhDuQ1IOChuxZFXoXWPm
	JpBS6uA9MPPY6AhvHajnr4txFS+yWyONjUVnN42ZZqK+b+YQrDhqbgVkUYBp/Ujfwfoz0cX/8Ra
	qBC2oIfnKYrySReg4yoMvOj/ln/refAtprIfTZslhjfD4VL+GBH8vPi+Kf+Wiepi/Vjox1icbO9
	3GF8ZkyFeSi3PWCDVMnCGxoAsKnkpdb0evrPL14xvV5TO7WLlGFlqOmnz6+TDEDMSAit15YmJKO
	SSlwOUB0E0sk+td6eH7E2gMjtW1jR3d1TqUQJ3UUERsLxJpPu2r7zdC8REBjiwqkU80YLie8gbL
	IEnPkLzhA7GRhEtYIU0ZT3n/XnBEZ0GNCXOln6IpSl8ztjfG3/t8dW3gxd/iV4SmaSTEeNTHTLX
	4h+Se9PPgnJEIEZ8Mz7hrB25xVAN+ban5omoLbX5wbgm
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr299974785e9.33.1798896651639;
        Sat, 02 Jan 2027 05:30:51 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:51 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 13:30:35 +0000
Message-ID: <20270102133037.6712-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102133037.6712-1-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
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

Document the xiaomi,pipa-nt36532 compatible. The Xiaomi Pad 6 panel
uses an NT36532 driver IC and requires two additional 1.3 V analog
supplies besides vddio.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/display/panel/novatek,nt36532.yaml  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
index c1ab793dd..4e56707e2 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
@@ -14,12 +14,22 @@ description: |
 
 allOf:
   - $ref: panel-common-dual.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: xiaomi,pipa-nt36532
+    then:
+      required:
+        - dvddbuck-supply
+        - dvddldo-supply
 
 properties:
   compatible:
     items:
       - enum:
           - csot,ppc100hb1-1
+          - xiaomi,pipa-nt36532
       - const: novatek,nt36532
 
   reg:
@@ -32,6 +42,12 @@ properties:
   vddio-supply:
     description: regulator that supplies the I/O voltage
 
+  dvddbuck-supply:
+    description: regulator that supplies the 1.3V analogue buck rail
+
+  dvddldo-supply:
+    description: regulator that supplies the 1.3V analogue LDO rail
+
   ports: true
 
 required:
-- 
2.98.0

