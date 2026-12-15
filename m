Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363650;
	b=eZQqkNZE0Lypp+k+oKRw9VT/vlBMogmC4CanD4s4xFE81xOFvXeheNxkNwmlwHvthh3b
	 nndD86Siv0gxu9neIzKutKugvlCafHaN4ApKTFTZA8IMv95WPrGi2SbJdMSrUj4KNpyNG
	 RxacJm8im7Vnh+XLTvk1PpXr7Mn6psRkdprXHPxnyQ7Yc/DGm9MEi5rr7ITC5LoUv3dXX
	 EfNV7s+j9bifn7+GENkhgksx7DZCEPrPy88QekifcngftD9J3nuLevWxtV4ITYfKarpNT
	 cj8r04/TYbfQc4V0lFFt5oIVALCNewt/oJB9wBG4YtKgnkwO8q8P45RqXEtVn84UG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
	b=0LmHIWj4D9omBIWID2GRI/erFfQKOK+rSHxvtFs86ZuC7hTgL/FxYRmMZSqWcdBqfoRd
	 URrC7K7w/j2Z2vtyuL+rhThsswrLkuwwyfT7YOSnFfsFHLL6XmiaPCoAJoncjpGvbeXeT
	 jkc4BryUwnhmSca5+RmsKNUgBIlefTe4wsxesAIr5Rzsa796xVACHvkwcVv6DNHFpgBGr
	 rEbFUdk97jvk2PY+XfZwhARya+G/Rct9VCXIKwkolnMIedjIg9dU+W7Y7owBrhO14JD2I
	 krIMnXEINGIZ9MHOM+02Ou7L1/jSZCTnB/r/bbR+21rhPzUIIF0uCeQtFMq6NlJCgqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42826606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42826606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so239368f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363648; x=1797968448; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=eAmBKobg8gwWuHOWKjgJrsE39nq6/3k23uq/FJqdmeDVnara5SxnXlV/tJ3rkRCYM4
         cSNwKG7kDU3Ze0Aw/mZ8BJskN+UoZTee09fmSgWmEAGmzQf+jPHgDIzFdJ9x0CnH1Ltx
         MpneEQDjklxoTpemY/XNkxTMVe/DudUfOgqAc3Z/VPmNvMSGoTGHwlW2R05rdW8shYUO
         W71iidKyln88dEq9m1NU4hx7oQxr1RodjWA/OuJOnmwqcbCJRJn9Yfm/UhTVVG7iksJ9
         FmiwQT8bhVqCSwXO4zhesXFb2WrcAau2skpJYgmml8pyQRTxX5JRR56uTgsoAWEQPkua
         JbWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363648; x=1797968448;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=w8ZmTmbIGco/mvqy9bKoZ4Q/Uk0priIS+87dJ6RZ49mgXZxDHKKhXA59rQDeziUyJc
         OtzvaABZsw60f8TSfiCSwtWIRaIUJHUgccLCDFuWeh1zmW0F+3Fz7mLOoA/q54LdS8Gp
         jxC7g8n4nJENQnucFfoAOnpVIZ5dPOm6k0uhztzBLTe3Wj1NYAZmaK+hupilobAAEttP
         llANsaEU1H/wDtOtD9Au3ERq7j4VBlmbFGIx5A5GKzwVi6k30nGO+iw8G8q07I6n9ycU
         L3dRMbtaEq2RNbc0Q61NbxAqQ+RG1EPyHmUd8kYFput8WrM1dOaIMUhuXSpAgMMsjbLl
         Q4Fw==
X-Forwarded-Encrypted: i=1; AL+hErEehuEvyuPMYzjZQJck1XbM6p1fYrltRgYGkXg9ZkufFgEBY+KCCFhqJwOk0MyIPfXiQiuaCMjvm3zg@vger.kernel.org
X-Gm-Message-State: AB4q+uGN9ei57/B4cYY0cd6EI6yDFke+FDy68Mp0gj+PocWew3CdfPcL
	Ldlv7PZaQazjhvDTXfHe+Xl6uWEx29EXJoaxziK5Ot1dWm0E+rM1/Bm0PGt+ZMTAMQ==
X-Gm-Gg: AZFdTZd58Vlqpaei3x3AnmwPGVVeyKXYZ6t+Bt0fJr69S56mTuNH6lWIgkoigIh8FhX
	zkoy5+bxRCh1q/wWIBetsam8P71Hm5OC6F8vYAmPdm92UNHDdoG6EH21UYU0a7Lb/Ggvv8cmiS3
	D33hSaLLtQgmwFECENLWYrEZtz7DbALJ29LK25+3/qfO7SOJRaVOJwYpSLIIXv7DKR7TJprckzR
	/WorwR8t7J04xYjQpIycVp7JxiX40mR+XbUzlkf2gcWJDOtJ/vJkNV9Fe08rgKpP4pkV5jzwmIb
	45J7u5AJWruiyNR8Iyy7V4Fhnl2NtWgbeT43Mrt3RfvHdKHlWNB2GbSKuip7W9Obz0d3R5ooh1f
	rinqRncxlF9E8n6COeXullklcLLMAMfmdtHlnmvbgbgYY4Ly2TitdkfzspCN5rvNYMPJ/8nL9Eq
	B5r1DfFSy/N4y4hYbJqpvwqSrVhaYKbRbYtLwwcwYqrjr/iOaJGqlFbZe6EjD6VPdqyWtdW04yx
	xdTj83XYtkCGZUs3gdMGAf+98Hiqsgp1ZeLwdHlfQ1m3bxyPTicN00V8Ardf+Nsz2ujaWcRRmki
	eoT96FI4MOWEoU2NCLG4xxsDtPTWYbf2eKC7RA==
X-Received: by 2002:a5d:59c5:0:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ea5d18a771mr529112f8f.27.1797363647785;
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm449352f8f.43.2026.12.15.11.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:40:45 +0100
Message-Id: <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>, "Conor Dooley" <conor@kernel.org>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
In-Reply-To: <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>

On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> > +  use-ncsi:
>>=20
>> Missing a vendor prefix.
>
> The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
> BMC chipsets using the faraday MAC.
>
> It should probably be made generic within the DT bindings, added to
> ethernet-controller.yaml.

About that, should I move it up to the ethernet-controller.yaml as a part
of this series? My initial thought after the bot mentioned it was to do
that as a separate one (which then also adjust ftgmac100 bindings).

Best,
Michal
