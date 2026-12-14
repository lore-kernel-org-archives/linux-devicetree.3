Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285620;
	b=zrNIHtuO0uh9uk4r14eJFY494+vobKMKH1txV08rEJs++SGSR0ueE2m0TV6lIlOhn7Pl
	 7UEQLVRySRQc/ICTNj7iJz21zfqJPnyFmhuA1u+0zpPASZifiyMQHF2Y37zyXOY8b8vHs
	 UhCwy5DFov//CzegX3vfHqq2wrXprxkRhcU5jugc80lb+4JMdXkCFHNSJJLQ3knXGijBC
	 s75//6QoaRW6o1rNn0jNP10kB+gkkm6Sv32/D+koWPM6NdqRalH2Ts94lhX9MyZWZgvy9
	 eOPpGlRPpsFnhEg5S5AKbheE53FIR8S1QFpg5CX9apLyy06Qbj0f80EExs2KL1UwMqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
	b=q5pOZS/IEMkUtDdPEyuT1CJ7oqyaTUAoqcKznn+SZplXJApo9JOQS4NRYUHnaJaBUUip
	 xQTEo806SuhJwqNetzbZGz/YujejGGEpjq7ZJWbUSPQNWrwSIcIAlX9Gph+IeK9c7HYM+
	 rPVv8UR64IYWXdQjudOCIrX9RuTTBelR8aIXC9ViqlxQIH2ENaZ4yN1hMEBpST4VjEa4Z
	 6SuWfr36suFM9s/lLsRQtRGHeZQ54i63ZTZ7dDtXHtSlkA2ynFrACchJBHzAIaY273LDU
	 P8D3sTDLUKfcNS1liCVW60GvpAfrR0btsG4yXmU5NrxvqnuGF/dfAVqN+xmg4HbwuMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FKo/BNip";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653F8606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKo/BNip
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so1403901fa.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285619; cv=none;
        d=google.com; s=arc-20260327;
        b=TMh1Z5o0diyJVX8eEj+COK+Cm1U614XOy2HAL4nTI9BHpbZXQma55pgpIzUULw6vao
         1Rh6U1ku4SmhwkfQmzdaoLp/xlYdJEQTvSSLwQtnTbPQNtDvUNdQXeFy2DzJr+yWsg07
         crRU4SDHKUOB383SFkHqL5qmpouS7moskKmNzbsKhdRKvG92ZDMdgtEBHGPw5b0zdcQq
         8qVhbPe17Kv9LcIFEkiE6WSqoi+U9kq87bAOVbXgJiyToNv8ridraZcVGNdDmK2y01yf
         Cap+VHwfYx6V8Z+nMkKNk4ad5b9t+8GpF9grpX/YGvbAPU1azpKScZWv2o96od2NbccZ
         XJZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        fh=91IJI1BSwL+MFD/55ODO1wIBzGl0XuPx5rMGx72mOnQ=;
        b=P9IDPsGLMOWDpzWv6vDzU+PJUtjs16QgEs1jyBt9uzQDIAW3AST+BjrAnEfJLVqkNc
         4bUN9ULV4e4lzUZRf2SdFfe5DCuDUtj+U0UmsayOTkRfP+hhWU11GjiHTr90IZwPs+r+
         o8pe9vAO4qy8qEkWLfm9zC2Pbe6MMs4wdFZkVCN0hNmcPsLekRbvgDfUZqKweRzQq9Q0
         Q4Ml+h+9ZQQvNRfoykkgCoNrHIfEkBQgSOBxW8Kpt+E3TgAuaJnOpjhpO2qjXPSEyw3z
         SsrLDVNYm/oCNu9FUz51JLTlhJCCEUqlrY/s9h0J1gZxqHP9qynyaTisvNCElDZiLXe4
         UQ2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285619; x=1797890419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=FKo/BNipuSqUW9LMD9xDFUuXdF2eVTmhadXOkpbxfG2s/FpC9rNE4mWuIpCnUcH6Ur
         L2chWWtqnezGai0BdBSE6BH95QWs4IQGDIOUvOkFI0O+4zLk78L1XgHRp5yWPMkoTAUA
         6cxHGRNFWH13DULkwdD4fF9UenNvSJWYRxkYz0VbOwVtMukap/0uzI5A9V0S+POscxrx
         7pq4CIMIT/a8TrdRTMCudtW3BFPSC22VLgS0yJclQoc5rYW49PMRYwj5rJChhCvZIhrv
         HTWDoMWZDRHmvIVT4J93msAEW2M9dIDkcFCaL9JwDFap2ZdTa0qan/mLaaJ6KU01EIcv
         g8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285619; x=1797890419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=2g7NgNPJOopNMRmJ+l8eSlgR9X8cMDE+MATYgqUygEVlwj++dS0ViBXir0fJTHrx3+
         mtPJP4E6qq2nV3fhgF3+KIGn2R3G97l74mDvUv42J/rauTHMHcncGdHvNqvOq5YJwfEi
         O+Nut/0/HrjZnP5dGm+DfwB4/SR8OvlceGw85yGU0r5wFGTimcG8qE2epapl2D24JFvz
         dnHuqeOB5qxkaygBtb+QML1A3uug9OfKXgs6eDnz/+bplY/hDZU5PVgC5QiMCMULmQe5
         2OH/lOaQs0i1IXqoOKk9V7RyyaNoa0pDCe/LSlyWeh6OVTbjgvIG9pg2YXGu17B3fbm7
         nG7g==
X-Forwarded-Encrypted: i=1; AL+hErH310JVe743QxWXh4SzOpOFWiifSQvjVHoPw18FyiHwhhJjN1tr3hTlbjjefZdmphwAmkE58eX5Ti7N@vger.kernel.org
X-Gm-Message-State: AB4q+uGZfnGd7Nh5kwP6SHo4ZumkfNaPqq18xLRnNDONW9IG6334D9aW
	t66t3DqCT1pSwdkMAzRUqQpyXeIBjqA1jF5EyQkwJwPQgIeeRZOgaYCI1EjAeeB2wyITy6E1k3y
	FkqYTqwbV0hUjlIzyrd85QXQSIeQXVA8=
X-Gm-Gg: AZFdTZeYnUpryN4Ju2ZGznvpEskMgHVzFiHXaN6oaTQvAqb+BRcqxflHUWJa/4SwgFa
	1u557nvrTP3YuecgIRHD75xYMt8sm8QW93568qj+LLSQEJ7ou3xCj7YvnAxxUdBjBbTVUZTtW0h
	Zl/Etrd/Utkl3R3xmsvKsZ+N5VvB5GayOKoI4OU6f4zw7GteWT13xPgC/9edgi10x9YQf1Rj43b
	stxdl3MC70FzU4p0VBqqRx91q4Pfiolj9KQwKJZ65jtY9mZ6o9IaV/iUB1NYks1I2BnKgl1FHcc
	96BzSc6fOD+8F9vt6Fq6lIgZC75XN4fP9a9gc/OF6vVOnRJ363lcYbFW8frIYNJNnrI/lhkcJso
	OYth60BXtMhEI9yWVozN28ikKZDpswMZf9xO9dRcy54We0oLnzql1v1RiYN5DEsiJcmmZJpl5ne
	P+8SZdnsAd45dDz3TooM837ItFCImfMzuiSv9u8RsyLH4DOhKddrNNlM0FUa0+tByu/MF7u4nyU
	A==
X-Received: by 2002:a05:651c:a147:b0:3b0:277b:562f with SMTP id
 38308e7fff4ca-3b875e1ab57mr1360441fa.24.1797285618556; Mon, 14 Dec 2026
 14:00:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com> <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
In-Reply-To: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 23:00:05 +0100
X-Gm-Features: Aa3M54qzBuS2mfzIQAi-wcaiIMR_baRnWzV8c4HI-rLqoBhHdcixKe864wyB1T0
Message-ID: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Alex Elder <elder@ieee.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 8:51 AM, Alex Elder wrote:
> Shouldn't both of those regions be carved out of the adsp_mem region somehow?

Hi Alex,

I don't have a Primus board, so I can't tell how its ADSP firmware
uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
there either, it looks more like Primus' adsp_mem is simply too large
than that the ADSP really uses those regions.

On the policy question, I don't know of a written rule; keeping the
regions defined so nothing else ends up there is the usual reasoning,
as you say. So unless Konrad prefers otherwise, I'll leave
sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
sc8180x.dtsi.

Thanks,
Robert
