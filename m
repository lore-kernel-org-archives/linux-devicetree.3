Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959116;
	b=KRcbHy1x4uAQ3r7gjYFngl831aWo4Iz1CNybAf56H85M37mpEaBp+/fR68dNxm153X8N
	 YiA4/NrpCMJwXAk/dOgV6SjBxpzioglM+yPikjym8TEgZ18BV5/93WPQbbju7q+abZ7aG
	 gsB/3YbjPEt1Z9e4bs4rrHpYUIX3PAqZLU5o6XamywhjxkPH/GEFpvLg2JPoahNvm6w2s
	 nroSaYYrYliLsSJ2bVMAfxDmGjXQAKLnI/m7aDf0tnDJK/WzyTLtu4TsTGdWIY+p8fXhM
	 kSb7igI0r2fui8ZsH24dXE4xj4TOSlP0JMQvvEnU991oG+dWDBSr0hQ3ffgyiJ+AwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
	b=BF/5tdJJmXkT8cAFnJb3kO93avP5iiBtUdlpao3/CWy4baOruDWVbbqcQulzQFLCFG6h
	 eF8C/SYV+Y+5G1U5I2Lp1T+rDU0N5Maa7rR7EQlWyLXm4xREKMyIFfhdeCctpvAfcHKd9
	 de/YToEe0m8IV+LOZiUHCWaYVmjcXKEbhCcknPjJRgpeDrzJptk0qUU4VPsMs0ueVulr3
	 e5+cIk5OlYHToMzWqjCc8ks82W8TPcqxlWVTXTKpFWwQp4WGs1/oZKOZwncSkHYpUIYCX
	 TleYiZzTF8VI7YLSBcGuI4iwtOUtEwDkfMPpmBZEKtBUblk3pv3OlzkyCl51n4uqMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=itAGF12k;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FF8606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FF8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=itAGF12k
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso826605f8f.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959113; x=1798563913; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=itAGF12kw2KZXrYOeV7Xh55H0kT769uMPgbTViY0xhDIOMd0N45BbP+Oii5SLrjgdc
         wv2mcemLPHdLT06kCR4/m5/R/q4HrgAjBBxuDwZ2DxNGewLe6rrLEk+Hxks0yLgP8iim
         QsxYhb0MaZHTJnr+6FnGbBZgiwkn8okAMOtIFct1KNUjB4WsS3jthjBRuorGu3JrarUx
         wjWFzhj4XzkEJ44RYgNGIjClj5GCMGvFI0MkvuWnYZ+NBZZjEb4z+vi6e9UZXd9oyc5C
         0uZNt8Tstct65GDM2fyKqnO3QFfqR7zUrxZcfBBhtQTuWiUyAUNF2PhnTWeVCbv5z7Q0
         5o7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959113; x=1798563913;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=MoF1Riyei/WRInWzJyZPGKccGZE/pp/xLN65/kv3AFOmgrSY4H0cNOJrCpd0VpHTyt
         b7XMqx8UKcX7vPvooZ+rj/G3a2p7Y7q11Lnz/kXWOIdaxBuqumdUE0Xe2kUkZ2pZ+ul7
         RzWINugtdiub1SWQYxgd8/543qkJrJFVnKrNDeOUu73MebTFDgd9HraTFQ2ZYAs2kVAQ
         FPTRJ8hzV48VN2Bu65JLaPsY7TXcWZUhKFcapaZIWzHlqgssZSUoFcoNF/wpKIYmN5P3
         oyYfkHtjM/v5TUfsqExko//wSh9/vCJpqXM5kz6cP5eW5GEjCIQ69bHu4umFJy3bxQO3
         FhAw==
X-Forwarded-Encrypted: i=1; AL+hErEVDdXt/4lZK9vcxzsBamcSiBzs/06kR8/owvy8dPYT0k4vnQQqNlD2N64XdJmRhSw8sie9HPcdo61f@vger.kernel.org
X-Gm-Message-State: AB4q+uGFDaDyEFKb6AuYRIAGeHL+K491uBrs+WmaIvT9qWrroCfitQU6
	FL1o+KHqpE/IKwC1sR5f+ybjL55GG9d/ZuJuLh8RVMWCKVGDCOVnxEFRNSR1Dt2QRGY=
X-Gm-Gg: AZFdTZfdDMB5jG5zBQhf3BM6yax2sD46K27Y7icfaG999CYjOic8a2JYwvoZU5RIWkD
	Rp88U6RJICtUpnoNEQBhP4pCJG72VYr4WsIdJQgSbqf421lsTT87qxmu2LBZvASriLrwN4T70ok
	hNfWJ4cJoXEEOaT+rrNXRY8k6SGjgLEao5H10DjCGQSV9id2aD7ZxMxUfUVLlYrbDM+KEEjIqsV
	xffdobWuwbe0Rd7Cv+RMC3MKK6vDhhXhMeA6t25ATN12DO0VScdQtxWozp17HBQxQguHvyvRYaD
	60iwyPGHbnRY1Jh3++ij0FgrvXhNAIga4TUt89FpZ6hFrhvcxGT2wVueD8z3lZ3XZrzhmTiZnP+
	7TdrpReFmONspR8uZnTriqmoz5iGihlHM0gEF0DqWGWFTXzP8X+j/J4o1q0Pac6MFqPshjWGwp/
	10jScMHvKjShPLV3UTPN7dQBzUllXO+x8KmV5QQOU594/ESwSTkK8xmcl7BAIM/Setj4ffmjd6S
	oc2lSoX3pYiqupjtTFCqiXaq31KU3G/OgyZQWwp1BgnUskoguY7x8xBxT1vCcunbGJMwdVPr+ey
	7vRE1+ghAHOp3Hy05lAGzuqGYQ6G3BXAdWVA3XpeR8iD3ac=
X-Received: by 2002:a5d:64cf:0:b0:4f1:37a2:cc9 with SMTP id ffacd0b85a97d-4f137a20f24mr3717254f8f.36.1797959113250;
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:12 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH v2 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Tue, 22 Dec 2026 18:05:03 +0100
Message-Id: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAL+tKmsC/42NQQ6CQAxFr0K6dsxMgyCuvIdhUYYKNTqYDhAJ4
 e4CXsDlS95/f4bIKhzhksygPEqULqyAhwR8S6FhI/XKgBYzhy43NNQSjASvTJGNcmN09/DkUrR
 UFJktYJ2/le/y2dO38sdxqB7s+623Ga3EvtNp/x7d5v1xMzpjTW5dmmYuRzrTtaLpKZXy0XcvK
 Jdl+QKim1dE1QAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1902; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HFrdDTZyFyZgvWTBh5kX2lOAtRg7VaomOZ14NSl7IA8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa4/ON/969KZelr5fXNivvXrfLGdu3xxiaBj6TER0z
 jG5kx7SHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiIVB3D/+ycjYu0nHseL1P+
 vl195xEtnlad2yJ1J5Y0Pm3NOzlPxJ2RYXaf9d7EygONb/99dEux3t9w8NPiI7faOeYYeHeve8l
 RwgAA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Changes in v2:
- Dropped the 'Fixes:' label on the dt-bindings patch. [Krzysztof]
- Link to v1: https://patch.msgid.link/20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com

To: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>

