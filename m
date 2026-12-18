Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=O2e9BaFNYrTBlgEXASaMkdfGKax3sllREDTYVmCkz3IFAI9pSFfApHcH/GqW89h1tpio
	 Q44Mie3/TLGiRJxZHKe13hsZsDY6u8Sqm5ceTnQZCpAI8+Nf40D4MDKTlmUz8GpsyyjwT
	 HmxIJ2FYtr/CneyHGBCmuNf/9eGAvmzdPGULDYFaa4ajPUiQrdtMoAAOlWrhhNVXFXku7
	 2n6sYfjkrvjZ/c4kHOjiCLak0FGc/ArnDq7NCxxS+xxnzFlWPD+sgu03RWDt+WxfhkZDN
	 479QbXbIZHsdJY87EqogqJvD15rjzcvenk7KImPUS6HhLgTrHtYid31JtlWmAn84D8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
	b=PT086iWCSqTKh7T2aW18JwH80Q0tyuvWmeI5zDzM2ieu94xfOEdhgAIzfP82qG0IpqZd
	 SeKAc3SNSshgIV1PgXbl0c3l0TZwQjc6LzsPbzbgeeZDCAlviiNV2/2l0EO0rVWsWpSOF
	 x8zX7S79bJnxa6Uxb0070JasPWv97gf3c40dN+R8hCtR1nhlFHoSt5aUDXRogMOhSN3nO
	 R1nXBEByZ2xhckGdQsu4CurT8bJbulOvKA8UuhuPrHuWtJ2t9EpmWNlhX57Ey4V3/wC3r
	 80hQb3WB2mTH2ckbfFNaY0zqq2AzzYrQqfAm66sVwVmrvL2h0SWfya1gcxexYMwAU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E17F606A697
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E17F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Ijdu0LXO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so362406766b.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611993; x=1798216793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=Ijdu0LXO7XR8yH7KCS1TBfk0TwKamLCRGKR/Skv15Vk7IlmR9uplNPpoyleXx6IPS1
         kHxDSJ4hGdwqGY3RVftI25R2KEYJEjoe44m2SNe3u4tGd9mXmfyz/rP+PsBmGWqZkQNY
         slW5ZUKTFPHctOB5AbgD78ImznE4cfoxNfB820Ak0OYoo3NrvOl2079/9JlPEPMz7k9O
         A1eMuP/AH/KqDZwaGEQQiJqfXAxOWExsSJ523SOZXNtROyVbTgJXyza4OczL0lEvpiIV
         J1oWS8DbaTuf9C7PBV3m+4Y3qK+5rY9mI0wbENO1YaDs0OdTFbmMuqLEo7j2hhUPvHlH
         OcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611993; x=1798216793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=LtVW9BcxG3ph6skzWWEHguY3bC3NaqpyYFgGh7EExKxt0AvGL/HdZufIiMAzFbVodA
         Bhei8UoC8G9VsQYk5Li5WM6zxItHxe3j5usU8rsIZf4w20StxClBp/u+x3rcoqNCj3kG
         QohfyNxhAN9Sk3i9Dn/waiEfp20Dkkq7TE/6pd2eMkxqTOir2P6JJEIYH4MY9tfQfVfh
         1EpU/g2eslWmMTI8zFZQzxce6LtCfq5oofLVLq0aC7/vnSl0lRwLAYUR4mhZMKxiWDfX
         yvLIN+u5/pEu55lryb0nxXn+de+gjODdBciFWry3JSCL7x8U5m/c6RwoOd6ZcWQ5/FRH
         yF0A==
X-Forwarded-Encrypted: i=1; AL+hErGdShoCmZ/OB3yNdfiXeEK7tsZei9H7ttZQ0EldWibbi8oxFfkAo8aJanHivjTD4QKEuX4if8dWYwSf@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vl8yzKd9Q6CKQQeGNGplQo3/EH+xK8lM3OoJvUuRrYclnk5+
	RDego+1QNbfVbIkMEqH0ZVusHQh4Uf8B1PDWuw3QotJIvAftqGdpf4JzNROJr9QepXw=
X-Gm-Gg: AZFdTZeFCF+uvwigt5tO6I720TrwqjB++dp3c0pP3P3K0vXT/2LBAGGPrho9Zu+7Gj/
	BVxqW8dZKSLZpuV54dXjmxsoHgLrvNFmc97FPTyn2l2yyxn2fjQK1UYwKfnWJRbEgy5/ynUKL6I
	hoI+pwrgnX7XTVIu9hngxz3yzz/QmExAy0B6okX7nREdYHb2J79XrZjf3MnOqeFLCkcgfwH6FcN
	sE1dqQTMR+NXI/Z/JC4nmP8wpGNN9C/B8lfgakoJ+zCgOSAQB4mm0TZNm0nnUqgzWH7IAFaGman
	OHL9jog8tvoOfV7RxdVXBwH4tPXvytDKV047A7W2xbIwACZezz33qp3tj29JNeRjuGS6edUu/nb
	vXnd9bujvT+Yj7anx6tAMYfLD4+kOMbp9l0Dm1jxFHCW5qH0gfPjxpKcKt+zrH/1Eg84Crf+7Yv
	7DOX4GKxThOEkLDQVKtSTw5MrmtfTTewx1C+zIJfBMa1DSmmm8KhNLurkJdRdGGBgwNsxgxyNEW
	Z7Qa7ixXtdOU/tnKXxTJMQf4W+uKlKp56ZgcXQjpY5h8B6SiJMTJbRuH2l6dqEmftRniTYinYR5
	t3Yz9bCQIlnsD3SMhfbeinT0Kdwz8ka8RcxOqc8x8ynlWGo3Od7ZcP5f71u+94vz9KQQbBupQx5
	MsnhJUKsEjV414vinSTS/b6JupUeG
X-Received: by 2002:a17:907:d0e:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c56a35c6c9cmr466051466b.19.1797611992833;
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:41 +0100
Subject: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=818;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vpWl4mhs42fKPtatK9tXm5kVYfkMuxd5tbhLivJDom4=;
 b=+aIvMToqHuvBVI9sgMoC9mTqCxvP6pAEg/jQPscbJcOq2k9+c/6I4HCnUSY+9tNSVmoAwR+fP
 WTD6q7BfYmRBL7bq/dTaud4XufXmry+IBGl4M66+bNOu7hX/UfVZvFk
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

