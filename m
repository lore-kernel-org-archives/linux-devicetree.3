Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895889;
	b=znyP/ly9MwPzx/58Rvk+YNDYVvUrilDDtn00m+W4OOwQAZIb/1ZIgfz4WfBhfTiTaP5d
	 1IcszwIjQhLAhgkKfR0BwEdBP/MGVfAqgwWxLeNVHc9vXugydEW2QEYWKFqqs9kgQ+fIX
	 WwsHogLRoe0BNlKEBQwNuJ4w3cdpq8NCEsR6amXXacrRuyfzZFEicOm7ybG2Spiwy9bsr
	 DL0yhmOBMY3RYyiUQnsxuLhRAMhKrsxhWLnHlh9SmYYQ+Zpi6P4EpIPcO/v8cZe4WJDiT
	 9RfLHPe89WomUU211mSMH+uvwe0NoPkYZrWUi3mrIzo763YomoRGm+vFxR4lrsWlv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
	b=Lq7gKlE3+8j+bptnHEmnYXeGbE4qh7kjTleLTv9yQApX4c0CWB5sZ1+DjerCO2UMHiFi
	 4AZxeAZMSl7pXf5PouaRrCSnOE4T1CBRD3aSIZWgXs2ewIRcoepeuBltfkIAsg9O/4DRE
	 HDfLeb23XI6Sy8of7W+XNTN7IQP0lYa2Y8WtOjc4F/SAt3fvSqVZNExdAqq6owG1ghdzT
	 RO9gbtzSlobQ5GQBYrF4+VDt/4Z4p2X2v/SdPe9IyXG5oJIA0A884qi6lneeabAhEXE5p
	 FC9TpJYoO13dgelagd6lLl1I6tKla/aEX3rEVnnYl8jY7NwqJ0hb6k5mbD1WLa0ZNDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78826606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78826606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12481699c88.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895889; x=1799500689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=HXfUIg0o+nTLKy3XOjIkXY67hLiOVqjxZkrn4YJj73TIN6ofKhgQMs68RxJKl+Ck/k
         i3zdXksPyikP6WChZAFyxF3GqRHc8tIn4tDVoqhi8PFwn0g9NGAf0YKzgsBIR4c8R+m2
         620hBmZYLFqw5nikXmjUqZXtAyWhvY7BZkGGrrF9NrG0iWclFMy/bKt9sifT+wQ+ASMB
         pHKGg+kNZHJC3BSovIf/0keG8ZWATU3Tpv1iRjBxsujil8m5fYJkLFW7guzyOOJPU8nU
         A7laf8OFUcCAAGzFeGRmE8TVOWNPB0bvFWCfsAewRaeoKnxzxEohXVqT5IUlv4IIKhpc
         yVKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895889; x=1799500689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=Hv7XoZjoK+klwIpdgdfz7PJUF4yrxHsIJ3CppGdFSuLWkodOfv0Nl6XnmcWFJy/0Lj
         7sYfPcuMd3CzR8wb2zi78LTcNNI5gXMndb55aJQrMMvdkpd9nnPIKHty3eknStGVrPBg
         fpv+rLnA6yAD1WEwng1jRAPMR0zAcuWq7FT62s57ls5G+Gccvza8jhsowfWdqbwTsXSq
         FECgP2b1nbGLDUQRux5ndrdOPBeXvN1mv74IPedYe2pUvHFOvHgOimyWZi9EDb5igXjY
         QV0CbzPXtDlDKrGzTG40bJ3QQAAA40SsScjL4sIC2uoCcqe4cbi6N5RIsOvjSumfdBW1
         WprQ==
X-Forwarded-Encrypted: i=1; AL+hErEf8cmE8qZyxBWB3Uaz9sa9nyz1l/8Y+5TaOcFQS8ivesAyq3KWQtTpYoLQ9Ke2EtARBknN2bbc//Tt@vger.kernel.org
X-Gm-Message-State: AB4q+uE9U1MexpVQfzt2zwFfsjLbqwvJDUTRNW0bBtkzAqOZTX4EVCyP
	OwKXuvWlB+GrpDT43iRTU/KxrI5ftPM5wGuQsxaIikblHbg6+ZpcYf94
X-Gm-Gg: AZFdTZfFzIxnuiPlLyiPRe/n5CAtyVzadu5R6OaZCC6kntZeABX7YWMf96JwDxxLur+
	zAt1l1ZOrcpibSheVRXaG5m6WL2O07kgsBysV+d7lo54Q6R+EvBEVLxL0t7B1G4OtIIZ7nArBgO
	E5tjjV2aET24HyYATKIQc/UeumD8XvbeC35etr+AIGIzNAA2B4QCpWaoq2bGxy5J+KnlhNYqGXT
	QsHp6GCcJLdF9HW5zKE+/B6C9lPQtLXX6SB5XbgWT9s8stdXNLU+i/517orRbrYg+2dU4LefRlc
	ZWPIkJbrvGSE767kvVKLDaIIfeC03asAAJ8bpjzVIyLL7sFtoNgxyj+4DdFj7sS+8cgzijcDEeS
	awAU5zmunJ+3OmXp8wbPw0oQXW3v0sqahBAWOhHF1dJvJtiY6/+W2+iT85hUODKLHAuyCk1//AH
	OMwR4h+zFMFLhR8Z/28lhG3NF5aG+BtUxtyk/FSfYsSxvdarqmaHA/8GdU+3MtS+sA+t/pJEA4b
	7UN8C+tdMfNoOH05jnyM5qz4dSw8A6Ml/JRmvXJ00j1r2oG05qGhAi/0btFgD0dS+CdDpbwEnKm
	bAHXajYHTKmGzf2orJcjbGcmJuGUT47U+V5Mn3tpSM1/+TeSevL3/JU9mEDSS1nJVo9Z7VyldRH
	FFQNA4p/v+5/QAVQZ
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr34185379c88.0.1798895888544;
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: power: supply: bq25890: Add Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:56 +0530
Message-ID: <20270102131748.84a0a227c820fb94@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The Silergy SY6975 is a single-cell charger with the register map of the
TI BQ25890. It reports a part number of its own, so add a compatible for it
with ti,bq25890 as the fallback.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/power/supply/bq25890.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/bq25890.yaml b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
index 0ad302ab2bcc..46ce05d17dc2 100644
--- a/Documentation/devicetree/bindings/power/supply/bq25890.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
@@ -20,6 +20,7 @@ properties:
           - ti,bq25890
       - items:
           - enum:
+              - silergy,sy6975
               - ti,bq25892
               - ti,bq25895
               - ti,bq25896
-- 
2.98.0

