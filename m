Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488622;
	b=mJbzrf61mXSKI08aKqOE6iwiAUzm/fTXZA8y7JEyNNMUhiSCJILyKP1xDi0GCt0Jz92V
	 +JyWjq4BFJlErthNfnBQTPqwV/gl+eUL64sJrGdmS+cveIW47O84LNxaXuolZfVs2TEKc
	 zmahbYVTSMYoJ5echcOVjCg2Yxzgr0szZDCTgDvpVOIAz2djc2pDg2/849F7NrEibT6Z5
	 g7EhSxx7UnjwZujIOEYBhUxQDfzpcN7MdPFx35qkjYWkpiUik7bD453FuHFThy9SBVokd
	 eEi0tEEehaMigjqBL87C2A2BazNu1X4RDNH9rCQBCc4rYajat638vWPMJIZp4dFO3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SJAKqwsNbXOsD1j0WR9IuAS7jtRrqzckaVZWnyQTKes=;
	b=LHmvNp2OEctmXxzdmBR7Jnxt1FI2qJ39Z4UXZiPvdcE6iTL1HCrw7nUM13RWI9oxtBAc
	 Lv9st7b1Ql5zq0Ei/L0iXwVNV8jYGRYThkBEebR46SjweYd6GdNlHWne5UepLIIX2pz62
	 ZIFcePSwTSzEQqBN0i8X7zjmglynr8VeOEWypvJtoPtBfSNTl/YP0R1rBuw/xVLvH12jq
	 YUcowYehbxmEwN1YbNi6ngO4oXlg0Wush5ZjIBrjlo8iIdEPysGOr0rfTgkZT+I1n5xhT
	 VjRdxgCZu2OBwP4S6jQ7ap5rQcJ7UdTQECCV4yC0v1d/gBSTT4mFqWMbGhj+y++Vi8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjW+j7pz;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943D0606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 16:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjW+j7pz
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0220251c2so389946e0c.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 08:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488620; x=1797093420; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJAKqwsNbXOsD1j0WR9IuAS7jtRrqzckaVZWnyQTKes=;
        b=qjW+j7pzXfg4AJ+WhnvQhko5TmXdmv0FDt2/s52F79mKzC1MDruFO9ozNiJj+fuvQk
         o7Cu6vIt/Aquf/S2KvcQCy6cVnPTG+B8NQUuHcRWSk3C0ymnJFzxnjkb4D9bYekuEqQL
         qycke3LTUmz3iNzct87oYL/vZoPU+5H7hkdTUjEh/aEQM/V/Y9nFQobVB0Q/IKmHCyh9
         QXIyzw12IIovAJKLxrkkz/3HSpc/uXN1oASQ7z05+58pvCIa0cOqjOqo6QiDfBmJDq2h
         qIkPFzDTRQ5gUGfr3NSm+hseltNXlQBq/kLhbWOcWSIOmIR7UQvCNV9dSDDIe80PaEAl
         ZC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488620; x=1797093420;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJAKqwsNbXOsD1j0WR9IuAS7jtRrqzckaVZWnyQTKes=;
        b=hSbQkSAS1unyrPGjfd9u4gTFf5BGz8aeUFenb8JJuPo56hG2sH4xq/mocJCkkgEBwl
         UrboGIqIN0op1DwrDwCRR1twq1qL+PmxwJc4m58pPOkkX+DuwVoJBLQQA+1v94NIl8XN
         nfvIu0aCCun/SLINL84LvkpJ6SipLH6/BC32FCFmTuK7EG3CRmUczfY9ii2LZOOWHuBg
         gIEMJeRyHIPJqZZOYc0FyTcfR6d2O5er/VWJ9gjWui1XEnyvHvT3dhyBbtLv+V0hHckh
         6gOfuwqpA669MkZMVybgNEVWsi/zCBhP+SFApEG6pxDOALBKmXrsRSpz6BgYbcBK2zV/
         VoJA==
X-Forwarded-Encrypted: i=1; AL+hErHzPqsOx55FzU2Q9E9Nfc+gCvy02jZfcifs7gKW2BcpIVMyp4w1l80MbH/xyKkwRxe1XiV/hHsCily1@vger.kernel.org
X-Gm-Message-State: AB4q+uFIS+cTdQBMcWyi8lIHMw2R+mcoLUCI5o2TcfEFcJy8wEVIKcUs
	dE8ifMKRz9o+17bTmzBegvJPUpfKc+xSmYPC/MQV0NCc7jTx2bIaPwag
X-Gm-Gg: AZFdTZfAVMyHB0h3xec/NLMq6RrMekAk+GP/5FycRw90y8Nl4RzuAQEJLJssf36dLoD
	BofiAzPPbBMbGIsWw3s08o2j35MfOOOhRV8bn5p5wtdJz4qeA+Yqsau9GkmEtQTyspXWmy0ZtkW
	IHgQZwwEK/xf6dcdaubRyptjOgX50rdBYTWB6J1FS1QWKDAFMvAaQ49z8CNF+yod81HdZrEo0ZO
	dDjR0kyWtFhLN8xcCuI14bXHq7BHCeKjBKQ+gkqd8gBbxXSSbAc/H6WJPyPEKokQNZwSAvEKRm8
	X9yTF/BezKd5idFE7WVXP3Dtmhjqe8sTvcz/ZZAox4XCgMfV3BKlXOKr1gWGrNMPqANC2B40tTK
	bkI4g38/YoDn9RfWRTZruK98UUTzIafR2Wdm/4eqnPVT8DsHEDd99hQ4JNDbsx8Ge8ogB0yeWAB
	q9YqTopWes4OoIX9AcXUcGO4oM2V11ouEZcbuYzgUs30I55x53IpShBNcqW37FiBZXVtcyQ51Qs
	UFaeXlmfAQkpGJwA9M8lLaVtFFc693xOhROOwYTXCS4bSNuzWNzcpKpDN6GKf4a+WW1fV+975FB
	5M6iSxZAsQwpPv2Bawn7e8zpNJc=
X-Received: by 2002:a05:6122:17a4:b0:5ec:d70c:6326 with SMTP id 71dfb90a1353d-5f01d0f9cd7mr5396103e0c.23.1796488620497;
        Sat, 05 Dec 2026 08:37:00 -0800 (PST)
Received: from localhost ([70.52.169.41])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm2754172241.8.2026.12.05.08.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:36:59 -0800 (PST)
Date: Sat, 5 Dec 2026 11:36:47 -0500
From: Richard Acayan <mailingradian@gmail.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm670: Mark the ADSP FastRPC node as
 non-secure
Message-ID: <axQ9n4L2KX6UYaKh@rdacayan>
References: <20261205123947.1063981-1-gabin278@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205123947.1063981-1-gabin278@gmail.com>

On Sat, Dec 05, 2026 at 02:39:47PM +0200, Andrey Derkach wrote:
> The ADSP FastRPC node lacks qcom,non-secure-domain, so the fastrpc
> driver treats the ADSP as a secure domain and creates only
> /dev/fastrpc-adsp-secure. Userspace expects /dev/fastrpc-adsp:
> hexagonrpcd, which serves files to the ADSP's root and sensors PDs,
> opens it, so on SDM670 it fails to start unless the device is linked by
> hand. Without hexagonrpcd the sensors PD stalls and the ADSP restarts
> about 40 seconds after every start.

Yes, I knew it wouldn't create /dev/fastrpc-adsp. Inferencing from
CVE 2024-41024, the intention is so access to /dev/fastrpc-cdsp-secure
would be restricted so only system programs can access signed PDs
(provided by firmware and used to access the hardware), and
/dev/fastrpc-cdsp can be used for unsigned PDs (for compute shenanigans
like neural SHA-256).

ADSP is only intended for accessing the hardware, so it doesn't need to
support unsigned PDs. With that in mind...

> Mark the domain as non-secure, as SDM845 and most other Qualcomm SoCs do
> for the ADSP, so that /dev/fastrpc-adsp is created.

Is this the best solution?

> Tested on the Xiaomi Mi 9 SE (SDM712, which uses sdm670.dtsi):
> /dev/fastrpc-adsp appears, hexagonrpcd attaches to the root and sensors
> PDs, and the ADSP keeps running.
> 
> Fixes: 2334f8419168 ("arm64: dts: qcom: sdm670: add adsp")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
