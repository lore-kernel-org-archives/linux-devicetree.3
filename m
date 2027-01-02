Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889705;
	b=kxT6LS8GTySdYHhQlOetDnae4qRC1zQexKsqQJmkmne4siZYxSO7SRaHPQEYMNcatuRs
	 zIfKLp+6U+W3yoQWqNuWsGQqMLvwP7qAO/LEXrmfp2oT55Y0qlSweVxXhVL08/QRoSyBQ
	 vFlXcUxagp+QsWPW/NSY1USiBbbus4aMCIwUBz8llAx0uYcZHA86F/+v2HfTZfnei4dvO
	 W0g+D42ErGDimzU4Y3B5c/k2IDoVx4HXvNRB9K4rgihbjbPmH4QCnJMd6olFpXlpCwlju
	 FQpUbFPKGQ5t0T6btVxAeZg5ZsF6c88OgE4VYBwz6NocIgKuOL8XoN5+Er/Ot6ulvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
	b=ZSUbDNMm7fEPwFQqR3+d2NHV/wBDDXPH7Nht3lgBAfdr2ND9miIEUdFH/KDYKucb6mVr
	 ytKmmHCkR7qtGkSn2R7N4zBgREQoOojtuuOZtt+wGe7YqqQkkR1YEZVXRK83vjmPaaidx
	 Bbe7z1HrRGLEc4eoS9HqzKD9IRsTK0CmPsT9lMI4OhGKBfQuFCZYHaMKuAlSiD2MLwy1f
	 eWIOUfiU9b/+mh733d6VPR9ow1u6QxBhM7mol8uWD7b10E7CpCdDkhgBUoHg00A5bQlbC
	 AhqgCttUml8I6OqdOaerOGQ2H/xt7g2k/uohjW0p8DmMb1LB2EvIrFmrCa+goRiYB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGkZDQzI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E063606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E063606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGkZDQzI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so567570eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889704; x=1799494504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
        b=sGkZDQzIFqZnSDjPO+zaLqyLcJwSTTmSY07Vfc0sOy/6AUrBOi8NO7xyA7VpDrLI7z
         HfxfaqIB8yzyN6nRivF7RJB0uTA03eg8N1zryMEZkFWnM+UYvTHkVNST+JVh+hrd7LaR
         lHQ5m+DH0+huhGgpYAFzUjSz7JgIWvXSFTzuEBdAUDc8Etgr+s/gJrrieh2L629DMjCQ
         1YXMla7anuOkLCa4o41PvKwHgISbxaSWOaEmCTnbcUCX/5d5wrYLXxTKKvNY/+/XIq6h
         fEqON2UqnTkbVXu6ihAwEPIsgVtcs0O9PnOhXJZJa5QndVf3QntZ/DbwHMblApC6432a
         KAjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889704; x=1799494504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
        b=2Wg5oIp6n2hFdRfmeRNDRv54acUzCMihMf/ogEOr3vP8bNkbz6gnW8BGchJos31/fk
         upojfnKR1mI/6NcRZyoc2J1S4gKVcKLX3Ykmy8dl/roVYPRDYl8pLUt4SF1aB/tIGOxi
         +jeqcxyivQgX3sfGfB5m5YqOZ8QphOni7vGhb6cfCfhTnZw3acnNv5YJ8ta8PxIP7Urj
         EVnIYdrxI1P2QktfU0F+XXWURw2JvlVy3kkWuZrZ6q4qO7m3Y8nCrR87KUPqzVpjkYXT
         PQos78WufgL64ZuzriIO0r9HYWYvWcACO0PZvd3haSpCFRMBgyhTxSPTxCsAKmYFv1I1
         sUXQ==
X-Forwarded-Encrypted: i=1; AL+hErEP2yE1QrY9UUC6cVPJ2ddTb9quWg5EunJCvRHHCKYX+Wv5epXDnQe/tQDOWwIcO8l+COyJA4r570IM@vger.kernel.org
X-Gm-Message-State: AB4q+uGM3OwQFmEtzz6T9jN3bdR+1x1KKeb1TZBz1LMlnl6QxZTS5+/q
	1hKaNoc+LtWFwXOkBepITWEdGgEU6O5+UJ4JKIxadasqeL3YHCOh18OB
X-Gm-Gg: AZFdTZelWGvNwuW9bRJfMDzAPmmhByN3YS3auSm/BE09HuBrPhlUQMuvN+AQtN69qka
	SoaJFYldnwth0wjys2k4HhZYK3eApbouPF7U+AAJrzQ58MxNQs3TD5blgkvrQ6Jj6eVdw1q0SI7
	knt2XgpK3s6KUkLlf2foS7T/TbxkW2OTsdhED3aQ426a0N5XEvhKcFGP3gNlN9uCcoSywJUQoWF
	fYGT2GVm2WVsc2n9HdI1uuc9pAGYNbLuWRu4VxxUpSIVxLCWDYZzAKWwlrr5XoxkTTx3yUG0Eap
	yKGhe6KcXgSyazJtEj1gQJruyu/8IoFV5W29NhABdIYICMQQw2QST4F2I+FWplxCK6I0r73gXQV
	ze/UKWQl8ZkHa1k6UUvCJ11Yjr3ktMLikL/7rY5wXenjSJrfXIWTjT6VOkwvlpG2KeJlS7l2yb2
	34kBYg4OrvoyIBBDF+YmU1yLWYY/IneDN53KPagwiTehc+Yb0yH21wc7gDWwpfRLqdXjNkc8aMt
	C/9UiUlEYwvyUs+hFaR8H9q74N5sxkfYYFjX9qqL99+RWKPQy59sQ61m8QsZGm8s9dens3eXN94
	QCYOYyOEBx6JhXCcQOtxNPo24A+eQnUYS+VsqbmDHIAKeuxnqR3oKeBBMYT6txmnbd6JkUYxtBH
	SS6P6ODUmEfL/J6+5vtKdQ/sCkbgW26vg8VRxYqx086z0rDuWiqlnRsZmwpaoh+phjeLalHc2bv
	UeupxrTt2R
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr51297172eec.10.1798889704554;
        Sat, 02 Jan 2027 03:35:04 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:04 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH v2 1/5] ASoC: dt-bindings: maxim,max98925: add MAX98937
Date: Sat,  2 Jan 2027 08:34:50 -0300
Message-ID: <20270102113454.56170-2-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

From: Franco Ortiz <franqitto@gmail.com>

The MAX98937 is a close relative of the MAX98927. It has the same
register contents, but many of them are at different addresses, so it
is not compatible with the MAX98927.

It takes the same properties. Its PCM slot registers are at the same
addresses as on the MAX98927, so the 0-15 slot limits apply to it too.

Signed-off-by: Franco Ortiz <franqitto@gmail.com>
[Miguel: reworded the commit message, dropped the Assisted-by tag,
 added the MAX98937 to the title and to the 0-15 slot limits]
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 Documentation/devicetree/bindings/sound/maxim,max98925.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
index 121e8d2d4..e5afd611b 100644
--- a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
+++ b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/sound/maxim,max98925.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Maxim Integrated MAX98925/MAX98926/MAX98927 speaker amplifier
+title: Maxim Integrated MAX98925/MAX98926/MAX98927/MAX98937 speaker amplifier
 
 maintainers:
   - Ryan Lee <ryans.lee@maximintegrated.com>
@@ -15,6 +15,7 @@ properties:
       - maxim,max98925
       - maxim,max98926
       - maxim,max98927
+      - maxim,max98937
 
   reg:
     maxItems: 1
@@ -63,6 +64,7 @@ allOf:
           contains:
             enum:
               - maxim,max98927
+              - maxim,max98937
     then:
       properties:
         vmon-slot-no:
-- 
2.43.0

