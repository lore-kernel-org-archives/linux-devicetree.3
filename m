Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888958;
	b=Ates5xMXPzS7W8hLLmc8AKq6zEvG1j8ZfJnQSvvDQ7O5DDoT9yZXZHT5pc7jEKN2ISgD
	 BkYdMLzF1E8fGwdxo+HWiwXQ/aZLcwMQVMw5lzQwAjs4HPc9PM+TXzmvHy5eMQbK4sMBv
	 GrnPAAg9foatI7Y7TnYTnVz+yAYnf5Jgf2pr7kmvQzAcD9a8QEhpGykTZDryb7syACE36
	 83yborrr46W9mLW/I7M9V6Tje55hsT1GaEsekUvBveGhfknMMcH28JNGu6GF3Z9+EflkQ
	 3rVvsMVhRd/zO1I3XwbiB1Kq6EA0nV7/yDnCHvVeZsHDZBKsA9TXNTAXsCt5q/UewYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
	b=qVLizoM2V5h+pic/Xsw0t1zlrw77kCyUoGyVUB57rNFBg+z3gGo4t/NHE7B/CKnHRo6P
	 6vjOa1BV35q3PD9DfhlXfRk6kUQlCVxjKWHIVmael0cHj9f0cC1leTRHQYGzXEsD/yhnK
	 l8D6l1qZefulZ9xzEL7KcVWs1cJgKZhPz3p/EwJSe5NZtSwY2/Y6hffrE8pvcsTbYrQxW
	 SKQ02eoDIm/A7rgdHLIz0vEJkrwIHIxyXQrhHpjzppYsWMut6lBePG/X9utWVYwel5RUi
	 T8agn8LWTWf9iC1b5uIglAcWnVST0Xy9ZNesG3jhsE2nYqyg3dQeL9wL9W+m8QQo2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C9606A68A
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2C9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDKBDO7z
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so11963535e9.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888957; x=1799493757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=cDKBDO7z48epG+HFgErbY6T+PNWxpcodaUFtkdlhmZRN2ElojgqYK9KoCGh5LK3zbq
         4joCapUSXjPGirOpquyeKgdEIAU0O7JMBlihO+akZS4BAoQ3oD9TqvOFrBsHaphKexlx
         mT+7QTEBfXp3z+ABkAou0RKXEteq2JFMxlISY9u2BkSvH9jxe7jQPLf8K/Zb2luJCvOF
         j8N0jg9hZtd5SoYp4YHD33QqeptyYXoU5STn0pwG/oMbMpP4XzKsByebXPVxO6TFLA28
         fVC9wyx9IedrMmCuHva7ZN+pLDEvSMYePka52PBvZ7XdGHRFYwpPTcZX1GS5ODq0qrkP
         e/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888957; x=1799493757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0hAM78VIOArMLNqKi0c4t8gqUYqbtXGmoXsA2nr01U=;
        b=wQxJHpR50CIBWuUu0WAZUrVMO/zO5AaIuaGQz6Tx3eE6F17p9Y6KzCkfoISU3siMKc
         iNBln4WsnemKNnCCEVCcWNXj5eR7yJp/odJi0UHtNzJzTzPHaYDTU1CENk/+GRl/vk/M
         3+m/4Y39hoO8gL74r2+pr0vPh7jVFkYWXT+uI1uxiCYELo2JQP/2dKTeSpsWZf7udVX6
         vvm614/6VxrZUsGmGzLq3Vo2yZv8LOQjCEBnb0EEZwf7YxBIlEhuegcooRE4PBWve4jB
         E8b5dsXzp6YNzCtFltueCojZ3kPPBqlRcK7EAwyUDsXUm593kDin7YcvQmCfkXpPkUS5
         j8HQ==
X-Forwarded-Encrypted: i=1; AL+hErHYxvZ8ssN2dUTzUAIqFXqJ8w6lZPwEdx53biftKi9bkhvueD1tvo+8Z+dcUTRbdQyEX+bi1KJBHu58@vger.kernel.org
X-Gm-Message-State: AB4q+uGYMBWlS07VcSo5vs4hCsXANIgl7O+BtxdFMLMN3xU8X0UwuzNK
	1EE0SPm406aRUjG5586es0mlH/4zntGDQpke4No4lhevCE43UY0+fQHJ
X-Gm-Gg: AZFdTZe3j84waC9sVFrdayDX9dNeqUIJcd5xZJqSJYl3FB90Igk/D08guzA4iPYbPty
	aTiQanoZpr2MUqRNsooLUEUeqHUcaEYVaxJu3z31zcbQagSzRKYO0z+ABccPpF18i3z/I3d3z2O
	RlHVF6myPNNrNh27ygcH/uworoCTmWhaturyCUDrmKomjygPamaX+sNY6JVbFBhQ5i4oFtuetbU
	37alvX7gqI1l4uSLUR9lW5FJZ3gwQok05MYaZyLdAmNOOz7uNRxOy3R5NDATIQonJANRCjF022j
	sV9RLrFLl8/MbNiK+sV7LBznSn+vGQZ1sMgvL6yICXlILNXpuaoXhSSBvcDtOkpGZU0ay5Abmgq
	URj8tSIspakV37teiseaieXx1mQs+6mXMMJi4f2II5a6iMoQXd8oGOciPE3iVXnZse4qb3kNxCb
	XLa3jEfzbeo2ZXRyXdDNpGq6XboYfnYgI25i1X/LXhewenyGn2GLjCOUyC0urHQfH8BpiTH/SVL
	3nW27hHHK+w/z0QShp7xh+hIkARqMSTYnfBzVMsBQMCN+N4DlBfna5lTCxdW5py9SRP4tNWhlrf
	YE4adqUhC43oMN0BDG14i57MeJQinqIxwD4h4Xmz4j59
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr566435435e9.4.1798888956598;
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:36 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 11:22:19 +0000
Message-ID: <20270102112221.5509-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Add the xiaomi,pipa-nt36532 compatible for the Xiaomi Pad 6 panel. The
panel uses an NT36532 controller and requires two additional 1.3 V analog
supplies, dvddbuck and dvddldo, besides vddio.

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

