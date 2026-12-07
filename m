Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796650371;
	b=q6F9F9uDNnY0wZ6z310HRhWj5zGVqoXho7bXyY1pyxoIFW98wyVdcjfDLW1kLh/bxxU7
	 hX5qiqHg7saWLnaXu2BKyHHDdXQnQKdbIM0JrE4p0QTKpSLB1HxFGJRC2nXVKKLnBV2b5
	 +J1o5FE/kuvXJkXcoHhw34jKQvF4P+ae2jF/LjeeXWOKdLxfNqnNfPwmHYhxTj0qKNTs1
	 9wRCttcKfjDg/C4atx9YOGuCk9rJvv8fEyivQuO+EZC+gYynVMrhuZAwbBRkryzRulu0B
	 PBmr7PBmSiggd4CCUXBJ8SFDVfhfHEq71NlK8V5xSNjkz/FKs2mKmTbesChgewtp4EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
	b=5hXr1JMcSphxck7zlII20gMHn5p8XPPxYHeSEr1nlHpR6Lsx8yTCTy+QeMCrlITwhy+4
	 yWUa6VCk9j2qpVJiYNK+18cFREl3JdWAczzZ6kWSTaeJkBu4A0uHUqpyR4EplavEjEVoN
	 OpLNYrNePG2IfQwcKPmQUQH/VX0sVV/DzYkQ9DQ0HTzPBNV0rEdAyE+b0Xt5rWxfqggvu
	 5LaP6feGG5bUZ0slsaW2KlVY8Ixzb06bS03mJd2P7QTJnZNuT1b0hz+i/5c25A+pjdyCv
	 4oS5T1ni6u6brm55MIV2KliGcLfNYfkoN60gb10xPJiJgbxi/Uo3/Zh10Jg5gS9NrqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv;
	arc=fail smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF87606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so11026161fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:32:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650369; cv=none;
        d=google.com; s=arc-20260327;
        b=gbE19ZoMSt5dGi/n8TDvO8H42Aw5cxhranvMozcDN7j7ILD78nMM/ivYbkr9XkNJtg
         9sjAtBmIAEsz7aOB7BlB7svPaKC2kV9AyVRXvWOIu+0vwWlkUPP7jS6A5FApExTzrqZ1
         +79uacm3FP3tzHo7jD3Tg/8f6MJ+POBE+oOL0bzDqaIREY/evaXizC8acUsN29FeFiyA
         owGE/qT2jqIRNcQ01Dnqmf8M7tuEFFn7Zcn1TPJcc+RfSJn4/yekXciBb4ov6l0koVX8
         E1fCcBJyBG1kr7Xuh2P6BvYpiIlyQ2EghHZPksxCvXlwxT/vCAfWRXlGgMQ9WfYZSEdY
         e6pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        fh=qsA3PoB9MdYTzdkwe3HrAMmMHr0CaPQxNWcuDmuwTuU=;
        b=awOgmgcoIKbxJ1qFGdDtGb17sv6jc+htg6QXM7vm6QDsAN8JqHWLoDZrIPVl9DRRAv
         mRTu747h6WEWtcR2d6kXG+9LRrCco7+t3DbSadWe0rkQURgRklEo5eho1R/LaC9m/eR7
         sj4fAnxGEgfpWRHXYg6FrTIG/X2pDqCDEBAWCRsmnYydKvu1aDoP7YxiJfSZ00vt4cFl
         AEAD/6Uv/Kbl+AQ/cQflfB0VhEUNvGEvaA1v+el1d4IbWl77pNvANpECZxDXMdx4XuTW
         nOYucS+PTIOiBfMURzQu+uzrUgvdSaPgCW6qBx+pfUvA4jJCx76ZsneeKmLTYjGW/lEl
         IbOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650369; x=1797255169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=odgWbiYvuqCmktszOf8sHxVIGCiyJak8lV8CftizamsdbEzxyX/MLBLl6WlogEBavn
         CMDswx2KtKTd+z4DRVcbE2jaWGtTie2bqChsRi8yoiahFqYYpPCbAh0+L5DhxUGdLgLA
         rY+f5Ioj8Xiu70K9P19ZSrExWJi82Lgp78q6VYkwJzQlPQfriWWyWUSQtq7c6QSQv0zR
         Bu17aAI+AnliHRH9KAbxrNaG5JpNTYvjb6gUuMclwP0QShnynAgOPCnqkntel6xkr0Gg
         9Z/4T6u96eNRNKXBtQzAaK2zyUNhkEeVszV0XFonXg9tMH2avws1C6cEAur5Mq0rS+Mz
         JN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650369; x=1797255169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=co59SRqhWBmBQJr4FYq86VwdHLxYrzXrXz09ryArM2UQTrSBeUNounEeL6DcYZnAKu
         qhAIT70HJ3q6w6oiJae+PrB+X4VFVJp6ue4twoJprFtWX0mXegM2EYl9EDBLLj99H9xt
         kz+fv6kO8kYLiqTCCdVLRnZ0yTb0S8Joq7xHOXnWWs0+Es1wQn83akYzt362A9jpppgw
         E22GNLNae8ObRaF8f5ZWtUTiH0ct3E9XfNCk03C6J87JU/3k38QlCevh5SiEjpFVdNNB
         9FbSkzaf9pkZ4hnLMZ4/swe4v+t8LCYfGnGLspekhmN7oU80uzn06yml93IitJ8Slyw2
         BOMw==
X-Forwarded-Encrypted: i=1; AL+hErFHgViF7q6fYjTULSEMCVWmoCncw+yck/ka0Kv7smLequ63H9ZWsGmdHgFNPv7o4cTYnJztUrt74eQs@vger.kernel.org
X-Gm-Message-State: AB4q+uF5+mLBtZfk+Cd8txcpwu7HBNZnDo4Bc5JUyCeUZK3KT8OoEvK2
	TkjAmuw36t3yBl8RYsgymUAFxYFpQVvGwEGeNmCvPMRDJm+Ymjl3pYdVKufHecTd0dXF0JWD8Wk
	ZEy8OTSPqP9e5agEZvPHWvv94HcUcG50=
X-Gm-Gg: AZFdTZdQhObPrBVst/kxwaZPKLL881x26BzLnVcpxMNsjz2+Eg7gIAo0I6W5729VmPU
	Ug9k+aqXmrBzPY9PtIFAiF6v4/CH/v/fWyrUWcAZPEfTXeQONyX/mTj/y1UNQ6dmvOxZIYW5zn6
	uJGkzvl9t4pvnZRWvhjuiI1DT0KkFYvy4sdwb71uneyOUCmAI/s3IodVQLa8xvlNiPnW0QRz5Z+
	MF/P98+mhd6xangaYHL640nW/BIh/Kt6I2z8bqfrCY4kmnyYcNd2LXDqoAghHfBD1sSFpeA3/zz
	i1cduBrxUVEEoaYaEYLydsoD8kRd+4OHd9k8WLZFtmnZNmm87A/r9O3pCpfPvcsZMFf7tysQN4O
	3+eXpmCsyJYLUVU3zv2rXRnKnpM/mNqeuEw==
X-Received: by 2002:a05:6512:2204:b0:5bf:d9c1:58d9 with SMTP id
 2adb3069b0e04-5c3861e4700mr2222912e87.23.1796650368941; Mon, 07 Dec 2026
 05:32:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192550.1426401-1-jeff.roach0@gmail.com> <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
In-Reply-To: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
From: Jeff Roach <jeff.roach0@gmail.com>
Date: Mon, 7 Dec 2026 07:32:37 -0600
X-Gm-Features: Aa3M54o_PxLWEK34FF_T3X1giE4yTDKTxFNu73AKAK8el2wv9p4cQKeGUCXkQrw
Message-ID: <CAAnD8RZnakE-rraWdPWpT0kffp=MMYFSfQxwFh_+DrVTsBVy8w@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:58=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
> > - Keep dr_mode =3D "host" on &usb_2, nothing sets a USB role on the USB=
-A
> >   port (not tested without it)
>
> Could you please test it given the line above you mentioned you have
> a way to do so?

Tested: without dr_mode =3D "host" the USB-A port doesn't work. dwc3 comes =
up
with the role switch in device mode (usb_role for a000000 reads "device"),
and a USB stick plugged into the port is never enumerated. Nothing on that
port sets the role, so I'll keep dr_mode =3D "host" in v7.

Thanks,
Jeff
