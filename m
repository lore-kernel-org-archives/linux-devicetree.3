Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238349;
	b=MK8qEdjzF2RX0xoo9Dibsry2l4gNnoNQxEHZ+fPsqXH57P3vYkpeALChqhWMwipeVgzT
	 dkIdgDsS/3ntv8nufOzEMOxXCTtbqyU1Mg2CQTWOnkXzuaJ19q+JLOfSaHPT9PfAoPXDz
	 +c5d6x3/sPHRCmbdc5+vLMSeKg1zjt8WPvhitsWnc/mLeZnochkWRqhsYjT4ZKdNhdcyt
	 4O+c9/kTOHDOGd/1eN+78gL6ChWiOszX17z3Rd0scYL6KsukwDpq5CDnNog3UXctkJQqO
	 xGc9xJ5gJSrxE0o/ahbYWn5CeCU/OSQtLUpecZcNnk2dQgGmwjcwUIp0SODTNErP4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
	b=qTAwJJPRmKbZ+ytEBHEMyZfsyjlcqCrv75lhYuJAclGwIG0GIE2T3De+8wjetojVK/u8
	 qrddUT6LtZ67ZRRDeQ5qnSyBD2VsIphis252TtYus1Ms0Ir9Ki346FAdKXmB0VNCnjkT2
	 Q34SXzjEDexZuTURF5ODfaQvmhZlFJzRRA8vhX4k5tJfzaIUstWxhpZS7M6EWn91oLBze
	 3nDKvb/fpu9zFlG2mHj/avTCw4eTaihB8XbHlci226QiIIvJXA7EkQMxGYkJ5MG5AoWps
	 wcqPZQGyH4o2PsqH+UFonqmHSwg3pPphaxQEPTy0wE0FpDeR2hlhWilp3vqLDq5tkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718C1606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1782097f8f.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797238348; x=1797843148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=lqcE2gyiBnp0yu4d7VBbt+AWFbPQwnEWuujrQDBdEqac1yt2opkNcDVCsMhE1zboBJ
         oNmAPL02i+SXkhUG664UdnP0EG0St1Roo0xTbqZK/NVa3gzjelgK/Hj82fK0gULr3K7e
         uZilridyzLTclZLC8pN+VCdRHoaoZC379H1x3tknFOGUhdiWs91K3HbXhFFztgUtXNL7
         gwDx1Ad6uA/0y1aF1O0xC8FU76I5YR4WL+obm3ua4HgbluT87RMyEWDBhels8lmv92Uj
         hfGcPI9npGClpGlttm/BA4P0E5O+WetktokAGeee/GAwFQugCm6fhZk9H4anZTA5/hYX
         9yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238348; x=1797843148;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=kw28h1NakdKpt2kPAwYOSq9yS1oD+y7u52Rw4AnmeqVmbPDhbUGNp+7bw4ZcxPLxzp
         85X8hpatDe9woz74ot29Je1EWsjjzvVf/bbAdBVQkGpT/77iw64DHTxwTqIaVUUVuH2u
         dyogu5zO/q/iz0yZGJORP6e4ur3xHsk9F3s2LNTJu64QvVT4J9ki6eeqTlrZKtXd7GKP
         eUJwNlqVOV0RV7AVPacZ97VsdAwvD1Tftuoe7dESW9YF1CIZ4bOkCffqOMKnXuA2VkEa
         uoLiB49UHLYOSwwslJoepUSRw0AxvimcNpaXXaes1htmWY09yOQlEVYGaYBDASXNtaWY
         d09g==
X-Forwarded-Encrypted: i=1; AL+hErGYkCFAEtn3vwMLwDtdHhCNnZ4q3Bf0p59ql7i7w/H8ZnAbj4PunTcZRkkGncMvHYuJj0fRx+h2wPqi@vger.kernel.org
X-Gm-Message-State: AB4q+uEcOWFwpR2nyeQGRGC7a+FpZ+vG/BqAF58GCaiL5+rhgneX3L3O
	eSYDTafC4ViVJbPl3o1CMDID6K2ZLZFt0jbSN5opdSLuIT+vc626CVe0EdeNXI+vJ1k=
X-Gm-Gg: AZFdTZdyLaNgczmlTF55f3H5RlEei5NLRZfLQAL5M1njuRahNowGfgDGSaE2xP+rA6O
	w5yXrbyl2WCjMF3fHJrW8NNz0zBpshOv/khC90fAmZHvUWKy1+65y4NfTlknDUV7HgXwSoVmwVH
	prGBM0Gtw5zyKi27UPdVDhY33ngyDtFEhiXkYOuFmje2/dkMM/kD++VO9AHKSmnEwbVmiKJC+W6
	Ba2A5LleFbl6xzxPv7g3ZlynJvYXaUB//Ee84AJPh2hg6+bNjsrGQB+8aAGt+N4H7K5PwhYtxPZ
	F9wG75hyXBd7ZI8bKKBjJ65KFAZv118bKuqxWcIZ7ZLDVrT9fxvQaAcZ4rK+FxTy5Nd42KXbYF/
	6SL6et9XqP2SvWMPSt34wT/xyugC6cV2snOSm9iK3vrnQ1v8WAnE9+WHq5Hwwnmk9C0q1xqFzFG
	obTDvPEtvBa9GYZHBxwPAx70zbzBCUD3ZVOthQroM0r3lLI0GZe2x+iFKQB5DhVIhqiMGLvAU/X
	Kqb1CMwcMph0etzyecAtxdiKvtdn4Bx/cWOb9JQ144AA5zT2ypQmTlufI6cO4m4lpXD2dSF5JZy
	LRdonjZasJmnO2bpHxPWv78G52AqCZkOH+D4KorOn6Lk3viyVGp8s1RJQnVaxwh8G7V9zjY=
X-Received: by 2002:a05:6000:2c05:b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4e558708269mr8658968f8f.33.1797238347605;
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm8012800f8f.40.2026.12.14.00.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
Subject: Re: (subset) [PATCH v5 0/3] arm64: dts: qcom: add the Xiaomi Mi
 Pad 5 Pro 5G
Message-Id: <179723834678.2159851.2757046192208131085.b4-ty@b4>
Date: Mon, 14 Dec 2026 09:52:26 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 07 Dec 2026 15:16:55 +0100, Dawid Wróbel wrote:
> The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
> Mi Pad 5 Pro (elish). The two boards share a design, so this describes
> enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
> differ: the board ID the bootloader matches on, the panel compatible and
> the WiFi board data variant.
> 
> Unlike elish, enuma shipped with a single display variant, so there is
> one device tree rather than a per-panel pair. The vendor device trees
> key the touch configuration to a display maker, and enuma declares a
> single entry against elish's three:
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a9083f011185065cf8a5118ee16750175cf130a3

-- 
Neil

