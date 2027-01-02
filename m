Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897337;
	b=acSCmGoSqdOtgouxyYXi15iDG3Oq5i5/D5R0uuROHHIEbajG6sHUvFsrLdDzooeXKymf
	 BG/bJnTrBh9QRRAKz8vfKTCG5Duikf08ubUQaviRlfGz5B/8yt8b6J7knEiDb6626k6gy
	 N+8439DDPHoUVpqU1dvjPz7f+DC99b0JRTQzeQxqF7EsmA2x2vcOQYqTrMrJgDhZPH90X
	 JIxVM9uQddH1ufr6gxTqKpYqjzg6Kf9ymml3GlQYXpAqj1ah8pH4sGQFDLqRJadzFfbES
	 HrV3vR/4YUnt/7WE9TGvSbVBUKIgogRWWD8ZVpf1pNwuJlO88HNjH9va7nX5P5qc8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
	b=d5jJ4XZPrG3X2SmGPPVhoKojJPyY70f6FJxrBg5k847ulqKwZuQWXxkA8t5CvImTCrqE
	 iuMCMKcPgym08vYWvsTbQCQHqE4DOW12Dxi5FNobEyvN5PP9ZKqNNTRQwK6XWiaREyiQu
	 QvBqp4kD25FNAiNN8z8fPLTv/lvBbPd8pY0T7olMcQEdViUGCf9u/E5MdiKlzMiJ/aowT
	 LhsJsBc4n3SxTPFEFieM4TJUqQpPCtA7CTy92NvT5YrlvxzngeJGRFFFV/a5b8Aeip6SU
	 aKePPhhFjGUNqgAN1mce5d2wOLXPN/v4EUicBFL/OboTbj0PEjrKVMgL3TodVCmx8DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lz71NqIn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C396D606A688
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C396D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lz71NqIn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so701875eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897336; x=1799502136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
        b=Lz71NqInAHg/VdYUaAYLaJqgSUnilC+xFhMtA1LbpOjwfasOd2iLuaVK0qM0FZ3PuU
         9VNQwB8NK540PxYvj+BmMGJYEJNUIm+x2NuaJNm4uJqiOJceWGb2TEBT5vY9jDDlSnWZ
         pzoB6Q2VQ7XKIGbqonjqfkp4ujBZNTJZS/FxiN/ZUyo4cCdxK6WKxzJNWSvhj3uMZJwa
         0KqD88ty7yQEsTFvQCnNQy8injuUnyTb1MYcANXhDYUmggL8bRlklcVOaFL4b4cQUy4z
         HTy5L8GbBjzcwzv1NfoEe/d2KVDzu7Lt3Gggxng+55icUyxi0SSa1jzPYmbC9tiZaYrb
         PYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897336; x=1799502136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfjgJPWK60uVCXX30VSf/3W9GgVyeXdUQ4TOIKoRJWI=;
        b=kMOEoUFXKMIem7qOw4uj0yyggMUTXXQGu2SxpLWf8H3ZcGJnzumV4z3TYgT43/Om5A
         b+KjLWG5eeBo6HLF15tKT1NCk3dlNEXk/X1pW4DmCUhdcIrr11p+obTmT2NdwcpUuntj
         RYWF1npAIzI4J9/60OU4N5OjdEvmHbddZxbPfNO/1v0GBlGrvQlLsfNh6KEJNQSyPgFc
         iADd4Gvs2EQSN7J0yfThWTZH7BEHPx2j38FcLckjPjyF0mfeIL3oeXYlbAbsPjpnqdpD
         K33bAKjGoDrMCUX746HxJB1tKQeVfOGmzFhIMRSBLIeQSz5+4Wk6dUA/lRTvvrUCS16w
         ZpHQ==
X-Forwarded-Encrypted: i=1; AL+hErHMMLa9+oP83IdKpI0EZHFQN99y1xsIhXNHb4OHo4UfaxmhCKT5S6Z966MUCy4a0aIALRreWzt35Njd@vger.kernel.org
X-Gm-Message-State: AB4q+uFPeS3bNLziG11Ydlu05r0QX9/Fvorvb7qJP3fiNJlsg9ZtkU3O
	y9y2ocHlho6hNpV8I/oTJVD/4WWT4xFM2SUUBu4CHacrOMLBPXCDOFYi
X-Gm-Gg: AZFdTZcgoiTuGixKTStysw1OWHBocCM9CXIAzwyK5oYSQIPMrhEPfHrcYU9wbTxMSxr
	JD/sua7HFqPWq192pFaSN30OLysrMyk74KbaL+w1sLYv/L3SQBm2Ow/1ZaMR8PUGWR7T6UedGpI
	n5W7pjHcySXMBcdwc3rYfBxlC3dsUy6BxyqK7X86wWubvfUG4dhOUnqVtACy9gMlNg6OV01po4Q
	tvbe7ngFmkjHktoApOgECQx4Hs0d+NO6JFUwYLs4QxAxrUB4JfMpj72dh9LoFNAYWeEd4NvzAiH
	NUiusuwlizNkmKwCRM9qhtgj1adyPS6ikqZJ76JUbhYsuf7pw8GMRtUgV8/YWldM+to9g8OSQFB
	wzuW4UvTTYEWRW0lrM9ZYyhflH2f8gYBS9LIvktHjYZpm+oMptHA6443q2UPzKu1JXMc5eGpEUQ
	HoMym5TMwZ+wszSU4AeTDI9Jeqam58DIKAcESpotCY9lwyoHJd3VlxeGwIwgsRvPCqPoebDaDdr
	N1K/DWwKICyiRvUqqxHnkglrmQ3G6RZ0WbGzsyGqRMgBl4Furd7dzcRO6JEWHWWb+ChAaoqpLsO
	WEZbewAS3CKqb47NpslLXaZcDyIOUJEH1lq+iTN5FS4YOyyfm9FPHghzZfO0nWEcgyCdMLYdlHb
	Kbnu57Zl+Ll/YgOpz
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr54386055eec.32.1798897335811;
        Sat, 02 Jan 2027 05:42:15 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:15 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: power: supply: bq27xxx: Add TI BQ27220
Date: Sat,  2 Jan 2027 19:12:01 +0530
Message-ID: <20270102134154.024e5ecbd98fda1e@lapis-mainline>
In-Reply-To: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
References: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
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

The BQ27220 is a single-cell fuel gauge with the CEDV algorithm. Its
status bits and its AveragePower() command differ from those of the gauges
listed here, so it gets a compatible of its own. It signals events on its
GPOUT pin, so the interrupts property applies to it.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/power/supply/bq27xxx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
index be0f1f7292c8..984903a6fffd 100644
--- a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
@@ -21,6 +21,7 @@ properties:
     enum:
       - ti,bq27200
       - ti,bq27210
+      - ti,bq27220
       - ti,bq27500 # deprecated, use revision specific property below
       - ti,bq27510 # deprecated, use revision specific property below
       - ti,bq27520 # deprecated, use revision specific property below
-- 
2.98.0

