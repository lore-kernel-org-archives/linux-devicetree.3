Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108553;
	b=Z5+tkfPs1g+e5+95E54xwo0x7CdZ5Dwal9M9A+e4MbKc0fX/jGAfPzbRMiUHIPTFgX/w
	 yyVVq3SB39/kXjauA35xSGNHbjJ6ocKDPCGT38KJQ76gmrnRfyUcBYJpEbIj8HevylJ9Z
	 Tl6qYXjrtaNoN+j4V69KIeVokNPxjG+A1PKoMF1rsXwwYTKUgq4o7ApMKB4pWvPr9uamY
	 7xtMKeUZ2h2YCKCKQcek9pcEuYXj6Azn7jE/XBeSnTvVJM2xXEVXnoSHRtgwhZ1mBytRv
	 ts7860bEP2pAYqZnQgGy20If2RAgWb3Vt3gBEP4Ubkd9b5wswS47Qf2qqW/j2kPlhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
	b=07XthRTrefmIeoGmRkySH6Ns49DJtP21sq4tjIiMeneduMGLdI2sWvueS8Vyuk5s5w1o
	 UWie7QtK7miN6KT/FKVQ3hBG+e6cNc5tx68jFg1oQGXQlWDMKsrZG7A46M55EtGXkuQJi
	 DFkE2dEoqwuk5pMHXSMWqMnolcB75kLEkVIGrcudPVH4ar/bvhHhkSNrQITI9vornlAUP
	 3YWf/lJ+nW+JOIsSMDrkfJbFIEvOMDWKCpkNbXlwCUMzNSCHBos2pQMkv/RfMu8B0Gd/M
	 EZzhG3XHKBaCu9U1kJEyd0XZk4A1CMjCisuG/PMX7V2JPbxMGqL2mmH6xynu0K40wYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14168606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14168606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso25710005e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108550; x=1798713350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=KxlFH1bUMtcz80LrHnBMq6RGpzIAHGDXUIAfLPxH+ZgdXA3kvIdO433Vx8Dv0SNW6t
         +S5HliabGgH9ENvcoh0MPCZiDthycOQ5p1e8xfo/S+YkQkD0QGCW9OXS0YB/Zb89eYWd
         wfN9BRzPaQ8z7amnB0eLH1d8t+UBRm1Yur1t67BMw5FdRujJBQVYZrVgSbB8Tu2tXUFN
         lJjhoubnXwGnq6HSasTWkfYnG8bjDm4WGvvZ3mYM+tVc8Pyhf9BkEnG/HfIVOUEI4IQ/
         zPZO5fVkxLFejhfinpaegZB79Os7AwpvGG7AU+doyw5OuaOsHS8+QiiwetPR5hSOzLh8
         q+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108550; x=1798713350;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=druiqTQVyCLTDMThaSuGMVY5BcQjLUbAxXnlCzbMqwvopap47fwd/8Y7nCiCGCteq1
         ThPBjnELvUBWdJPOiPYqCMNf4vYeATdwV3/wVWNcW/a2Vbj5ushIbku8aINK4Vd0EDNi
         9vksVtPhpYDDDsNVOT/jY4jqzDumC4DJFQdFOy6kn11e8p2NG0T4NqGKigr6cwukXL1S
         aYqDLSrJoanruso5m1vGixyWtMUx+97q+VtDOFtEzASB0J8sqHAXmc3itkMl0Zb/3wQ6
         avJ3jVPNnwZWhw91XNcfQtNHb+4PF/ltfgy2eVQlILnhYe5Lu6mEuDn3C8KNNLqBewvM
         bBAA==
X-Forwarded-Encrypted: i=1; AL+hErGP0EPKW0kXtHFGVGt3UPdZ9ETUZ5vHD2Pfj3/InCz2a7gjbG7fteRqdQDDmnEnuQ83FMLTt/gMYAuM@vger.kernel.org
X-Gm-Message-State: AB4q+uHP6u4JkfiWrfPI3Yp11SAkEWZcq56BzD1PqZy5zv3gxuIQFwlm
	/UQ7ZrnpaWF1KoSdA0ps3NvKouM/Q88q4PZpCPLA4JGrpwcMlUORxO6b2OPn/nqCz4c=
X-Gm-Gg: AZFdTZd/cK8BYYlB9nmE11TedODAfg12SN17G3bc+LM6TR3j1JR2cZ0369B3NbBPYzh
	uFw860GhfGcScJwB5N2SHMWeuGCPib/2grVxwKtLNoeGHWAAwaLNVuJxCXcKd9mautvxMHO5CCk
	bRaoKo8zJufs3snJEDVy/KzuVXqng260PHAHsBXoN3XeeVnXW6zABVgw0U/AUi567PrCA+nviEQ
	F9zEctHVytuxLVxmq1Eko9ZTwbGL6tkM/IroD+gbCQNDJxwLTInDxGvL9Y0kCW4UZajoOmuVerE
	9kVm4hNU8S3fTNSiCkvzAvwjiqR//9ToWYqRyN/kvFd6xHcYSRgKKHQMUQbhbmgSlhtKta2GRXM
	uxqimL11xggVz8GE5GNPjK1HsB23EJYZAdapwC4fe52zIvDELsbltKmVJrU4NzpmGO3bgiDg5V/
	LR5XVCGMKxYwPt66UMMIh1Y5U4GUvFxo03o7fe127fIhqO64HFa8+msjCg7cBo2vPCEE8Un6sri
	9Izr65zHdVWEgCsGjtLNBkZQDTRaUDiIixofatiRJR6RLii2tdWZdnzk7+mBai6eW9VYWiPQvvI
	vw+2JSrYZGuRv/KQhW4XDBRuPRyLxps5+p2f9WeXF+Iav6ltLIrQKLSRADcwlqzi
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr96738665e9.29.1798108550457;
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm24528185e9.0.2026.12.24.02.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Message-ID: <6d89caea-6da8-47ee-b23e-57856d85d678@linaro.org>
Date: Thu, 24 Dec 2026 10:35:49 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
To: =?UTF-8?Q?Arthur_Woimb=C3=A9e?= <arthur.woimbee@gmail.com>,
 Vladimir Zapolskiy <vz@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261104234533.3044265-4-vz@kernel.org>
 <20261224084045.1345-1-arthur.woimbee@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224084045.1345-1-arthur.woimbee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 08:40, Arthur Woimbée wrote:
> For the CSIPHY part, this is the SM8350 table I used with
> phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
> to post it, feel free to reuse it:
> https://github.com/awoimbee/haydn-pma/ 
> blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2- 
> phy-sm8350.patch
> 
> Arthur

Why aren't you posting it ?

---
bod
