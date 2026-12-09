Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843914;
	b=fZMK/NnRq8b8mcNkmQHpI8i1Ku56Dlq8/DzGAmrNoYsBvoXK2vtJufWbGSwI+v4kpvo8
	 yQQ8ccmTlf/47Ua/7Q4PpDUa5W1hCB2LaECAkMbbAutsdnAD660pB1MshYooJECOZPRKY
	 RFqYnatbu4PQ+7wbWvERQ0p3pq7b/WurRp2mE7pVhSA52EfxUR3zSQ9PHxi9+rlPgG2uM
	 AxJykv91y2qbO7QwMhjoLbL0D1cVOdmcjPOWIgIcayku8HryKzBzqAA6LIcEyggaaEAJu
	 dZxIDutZ+sri6F3qcVeh/54H2c+/cHxg/LNvkKmVFeRdoK88rnknaXaw9TyEFUg7NuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
	b=iD5AxJwD+i4aIKnM4vntyH6gIHev9TlfhS29cAehUSnWUrrBKzIUnK4G3e9NOKg9QrtG
	 qO4pIZJ2OVKlRyrkwtuU6frQg9h+3zOXLhofg9kgVTrel3D67m3qPJup9roPCyhClprJV
	 I2Jh/6bxwi7YkErbUkfk8Zj0nGtbKTQge25vWFawEu3RUKLqZpKD1Ivcms1ehp6MamOP1
	 rco0n7rKITRgrm4Yx+HkMR9N8Afr07fGMZMJoQgZirUNKWqSoTjuNDTSD3xz7IbAikMx6
	 ySdXfoilTopYdcNtYPECs3LnNc7RWxVUK4fypPm8oHfBGS/x2onHU1L3KKp+R1jHTag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/5PzPhS";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63342606A33C
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63342606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/5PzPhS
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so11127411fa.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843912; x=1797448712; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=s/5PzPhS5J+1YInX4erPQm1guKXOKqNvh8xLxpoEKcQCKsohcBn/8i8bj7fvx8xRDx
         TvezSJLX5Y+piPWMUUH50xhF+G697mamX/FioW/NfVsvBjwmseVzWoXZnhlLxe70Y77x
         nuV+tHrV2Vm826VcrfV55GvBmr16uAl0/ynIu7ymA5yQn12lJHreAvGqlHbqzDJOkpMx
         OjPx4zKjiipShOtn+WtVPdP4zJD+UpFMktXDowOMWnAMyntDIWQ30Gc/LAZtzYmFoZqb
         cJqDI7ix8JYt6BdJk21As8yQwpRmC+r+z2r/jsDKydV/gdGGW6W/sdu+vJnp9eO3mxHK
         Pqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843912; x=1797448712;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=UZuPtM9D0DIdOpIoRYC6QSFqSv0bUDgKWNEsVVMwsMsuVqTk7mjN0cU1Hkx8rrFDZ5
         ZkqFRu8JRwxvA9jyJwN/OHKz5xQb/Aa3AIvGHlbTFrB7Lm3reu3e4af/9i5cpetHa/fy
         CgeADRjtpkvJlr101L98m6S8Oz5c2ViNtb/TuWMMV5E0bdrmNoU3TqYlIaA6bxL5wuUk
         0oH8V3UzPN4MCBVc4GIxN1MsD5CbdgywW/DdLU7afVFMj9RCOwOG3xQESRBp2x1MkeC8
         Z2scvQ5ttC6xwwHXUlHU2/SY7z+jklBncfuaJYI1FLz95bqklUnHwK2ujmlaLujfFh3K
         y8dQ==
X-Forwarded-Encrypted: i=1; AL+hErH3fwDRUSTOD+m28oTa6yMHAm+RQZGWKIqGl2EUeTCidY1P46OmNDW82cOkUR41N3aQkOmkQUkdvtNS@vger.kernel.org
X-Gm-Message-State: AB4q+uFOkd89f6WQDH9nD2va0w68WxPTYFXVmkAr13CtbkThYsYsYKnD
	QRoKmMleSKAcCXKNY6aeHKOPERHqdHO2oV5/8bPA9jzpa2h9yPQIMd0O
X-Gm-Gg: AZFdTZdZR9xpt7wS/0LWzH9cg/yQvw4wiZSg0Ir4nOSPn45hg7GxsLsIu7LlnTmWo6S
	LYtkXczY+BAjbgLwELpOfFnHdoBs8O/5NB0oAYbMseZQBqmhj7m6v9KE6nZoaXrAofUstm7aokR
	YuCOLUKHuMQ6NYNXNkh4TijUuwt1XZHKvRF0WgmtJ9voD2Epv3WD8y/iNpoRaUEpEMnBInTVXXT
	XsUOdFqnkzxXoB7WmnT0j4YOOkaJBJTULzxVEiiyLo9yT0pnWL7ugXW+wwVeLGQjewXdj9Bt84Z
	oGTJy7woZsFVoK90IBUPUzA0UjCAEuy0W/S0NqRNjEBL2HcYl7L2bPWsezZtyZD4IMnIRJZvuN5
	lGvkGZezauS9ENUDvfalHcIAWfNAmH7xNFN75eef1+KpTAJSqdpOtaPoQPxpZIc3n7KYcIJR29B
	kazr7iMmq3Ph0tJbeIezWTo1rKZYRLRK/9CNFTSJlR+Jmi/wQlDs4jwl7cQjy/wIJJThGl204BZ
	F9L90XpAo71diIlIzGFuhrVQ/yBwNP284F+4o75UlMzCBw9NCHbKe5OGJdn/iGjQ0oS1XWW5k22
	jMhAnc24r641TBKiD+60EgSqyJmvyl33Zd5VWdsreqgsr42NhNn9kEg=
X-Received: by 2002:a05:6512:6ca:b0:5bf:b996:d8ee with SMTP id 2adb3069b0e04-5c3b4b7290bmr928641e87.47.1796843912522;
        Wed, 09 Dec 2026 11:18:32 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e287bsm720460e87.54.2026.12.09.11.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:31 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 01/10] dt-bindings: vendor-prefixes: Add Securifi
Message-ID: <20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":
