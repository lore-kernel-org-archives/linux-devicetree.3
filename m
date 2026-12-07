Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649485;
	b=UYLUvbgp6hx37RuDV3a6DcanL6MHNRWirhr8hywx9PI0RnzeF1dOCQKPBlqIP2ehdp70
	 AH8zX27W4OlrTcv0RoqF3Y9BzGLqIpLvDaoGzsZZGPT0xEeigbzXHb/N1Whowpu4/5Z5k
	 dwTy6V3FmBNn21SGN00O6T523GNjjdQlDri2eGzq/qA4XdW0407XSkmHsPZta0DHqfm9a
	 2EiSK8K8VpnzIBwugWbPhyBR4QgN3hRG578gJljjOxuPUGnYVVuJXlgqlQQ4vORycNhJ5
	 zCCFfrwg15wkfYEM+yRGAndOuhY3aigwLQwQp9r3UuqhU2aGkOVDN1GljyDizcAhFKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
	b=bvVRbKf2FIKNhyPFmis19Koh6/dRcnERhLX4lZkDu/AZdnqQhPs0oC4dWOCUThbDMsl4
	 uNhUV8phdxlIgjDl1wzcF0Sy7K5S3PEPt/PTwqAEhstyh1iZDso4KrtsAIXPUMg6sSuFe
	 YtZxugJNnXhtzvaMPGByEmXpt+O1svhJ6hidj40swCANuauSuqaOFvaXbEhHXvxXWZ/JC
	 IvkLJY/8gtawaS2kdpLeGpjxirTb3BUQbLT7o8WaahCvj7ZAwi2XIoLtY+HwZm/9ekMUR
	 dEoBhMmqOz5xcaRZBFmcFUex5MMF3QvVyUPLcwLMoFsTXtlnLubm49LndxlywXueudw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F25606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F25606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so28712171fa.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649483; cv=none;
        d=google.com; s=arc-20260327;
        b=e6V5aINmEI6dijn3/d2oid1e6pSkXZ5lcty3Exuq/99ixRgu+sdsuG1nhcLbr/nXm/
         KuPgZsBTO4Lp6M7FG9HoVpU6RD1ZUGW1kgM8nwkVnpqFqifLPUKUcEqI0izkSbXSunvb
         c1iAO2J+JhPM9aWCOxtErVU12kSTrSkGXiFHs7ACbGinVW56lAGzzeGuvi+yZ5yCUv4z
         JhY5QHemZW3oZIIopBIh4ZujfMBGYRwoStY4y6wPb5ysD4yDUqKKviA9IKtE6Gk3pE+V
         oa1daSHCTwDLXxSbXt/YKbT1TkZfUc+OiaB9yvk9ObVSR6nlMO6547gakUUAscMEVt4c
         VLUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        fh=YyIrFR8Hi2/cniDjgE8xzVEFbwbcxhtQecGrq4Gr/pc=;
        b=EKiCIZd/7nwOXB5GzNbldSLxsouo7F87aZVcHyeVn47fNzhaiS5MGISlvmNrh7FdwV
         zc20tjfUC5B/Qd15+xB6l0Sh1Pmeu+DNDzCX2QeJBEvUSMg91+MMZW3RZXiUS6Fwwjar
         0pEPK/Rtirz8Im+vd8l0mxorR9YrDNqEbT+AMBX067QZUfxW18LhA7vEE0QqwYdTQE2J
         q7PuKDoiPGyw/Bv8i7vHV221KraH1XbLlOqvQYiMq/ndTfUupsG7OQ7ncVjAjdAFJ05Q
         70ZOvXSZCdCEOILdHqVPxKkXVb6Oh+yVBOwtvZaHNMfpkGz4HUL3zXvGhRKpcnxQbek0
         gNDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649483; x=1797254283; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=qcLf6hrHCUpRSCIcU0Z+7umlJlj4nQCaANbVcrisAEdy4cPHTo0XIoBd7agCSdUbQ5
         YyAKt0MvoFeAhaw7uo6yu5c1UT/qmR/yHi7F7rrZb1lESAmLGO/BXuDuUHvYtn5dlWrI
         YXnFp60IS6N0NiaCFNh3C1NDpysHvYUODq8lCeZe8T9quoXW3G1aqKQ9WtBxvQIWfKxe
         PqgFsa2qAGS3y2iOT2cFnRT5TP5sRwMVj0QDhb9vuXueRsNcZt9tv6zn4NoWPlZo6rK4
         ucGvH9qLgbs6Gs+AgXp5rdcuzt6pa/S4D/kZzDvOvVYx+jffU/v/nqKaoD5d4jCAq/Zf
         vNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649483; x=1797254283;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=UUdX9QAAUMBDAsY8MnmxMiFq11iB8jXUC6gO7+u9r22FpbPHfiMH1jlOBOdJXcr4dR
         gR7vFQalqjIUPas4e8TpOr8BXbT22IpvxMHmclb5UF3JMAaEKWL6/uNPu3p2YOZcnFTE
         5A/Npb+QIuiGqW8XwaInbVk1Y3qpCTwfBEx7rr63nlMcr1PGs+O1eP7z0tLtv0Bcy2MS
         6E/qcCLZoSmherscHPjUf2U2duyJx7TcENY7A0Nm349DFFfptNjWzlWo/b1w1v38z1nG
         pyaFWGrZNXrpdcUrUKJPX5kVWyvkjV6WTppqe/6SWJ9zis148rK3D17ra8m2zA2O9Pjb
         Ln0A==
X-Forwarded-Encrypted: i=1; AL+hErGzYEjLoiT7sZeQ6aCI8cY6VhydyCeNCt/BKQmEstlsxexfftcQLSv73ar0a7iOs+4NJgLTGEjw6oqn@vger.kernel.org
X-Gm-Message-State: AB4q+uFWRtRG8sCV5c0bFFPkHh06fA4PWhWwY9b5iiG9IeqzMFryNk8x
	jFdCgq82zWblyq9GMMDo1RcVT1XcqZGGPtf6G7k9PhUAHvRYfuzUD5nwlz5zLfQdNzOu1MF6rsL
	txuuD/RCTWtTHjT+Iof43tlDCQvO/V8o=
X-Gm-Gg: AZFdTZdTKBdmYN2JCFH+wiXMab79DHSTMuCcY+EuzEkifsPyicnSJ6lEpi1+ORoTTZH
	d462p/LigMUFIS658bbYe4USKom1V3ooGRT/7vN9Daqt9uIQHSDaWTJ9kmainOaz0TKzlXKPKze
	BaQILbWaalG6o13jPGsmzS3guZJMfPUn1j/dHAt8HWckjGlgQ92G1H00U0wHtT1Ponv4qFok1io
	X4lnhseehka+N21Cklje7NUgmCD1RT3XNX2RSwgBrW/G1ZnmSwJ2qoArG4C+rkiXq/Y0C4DbQfs
	GfXpfarx+tcpH97Zu2YrWrJOB1l8yuAB6Xiz4JosDJ3CKJ1IkKmXBfe/FAXHve2zhy92w/QJWR5
	Hz9u7l19q5cTR3O0i3UjUiIBBmUXjKp7UDoqbke/kNrYQcyzsu09Xf00S9ARq43pjNJYJhKAJn8
	o2ZNAqCYIs+E9WeSfK
X-Received: by 2002:a2e:8a9c:0:b0:3a6:7094:b41d with SMTP id
 38308e7fff4ca-3b0043faae2mr20834451fa.10.1796649482830; Mon, 07 Dec 2026
 05:18:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:02 -0800
In-Reply-To: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 05:18:02 -0800
X-Gm-Features: Aa3M54qp2X4EfqURZKsflYk2Cev0-H-CMdCSx_7uzzTJYO1yeOh2tg8BYSTeN9A
Message-ID: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
> > Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> > which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> > (matching the existing gpu_mem deletion).
>
> Why though?
>
> In parallel, I found that the GPU mem region should be the same too
> (i.e. undeleted)

Only because sc8180x-primus.dts currently defines adsp_mem as
<0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?

Best regards,
Robert
