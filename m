Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233252;
	b=UUvFz+Nc7sKiWcNqFL1EoU2i24pB9JpczXxuu8vsnJzB+mOoZA8e86dQS5OHInsUcTfP
	 yK5w0S12GY0bR6D9cSIUe1G3+sCSH/bBoGIGgqIF5hgr50NQ3OwAXXM7mq3tAfZ9Lwmbk
	 /OxmF54W7fbHZ+fQByH/RxNPfQtbBDMugru5AI35Wv0uccYyjzyjmiZn9xZ1E5BUxmuri
	 48TSYVdTPI1+6+rsskFjQ+63Gt0cN7SycT3VuYQiAet5b8a12zBaYXR4l8BfgfDmnyRuU
	 oxBO/0l4VGOPmUVQr8Q3G5Wjfip0Qv1zD6YcFfoEEzEK1f6yq8XQ5lWK3KOBbY0etVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
	b=ESY2XkhVGp9BxOzZg2BfpoSMci4FClOSxKGZfgrSeqPe9KhXNH+e9gJyHhW85c3XM0V/
	 +9FClGJgegPA/PjMlZwQiWdEhIb0mAEr9+mVC/C1mJwbs3jVQPikuO/OHc/HafTiEBiaP
	 jPRFhQQhy8Vl2IIaKbbmyToucBm84ksWSr2mYUaW3OvqYKvgXFopcZ2GooFklMQgextEs
	 IdwvNAxx8soflP9kwJ26Dc2CtwMHLOYGofgzp2Xu6v7nWOQsFDKwRkCibWZ31jA/2WbwO
	 FgpUUldVsf0Ybiu2vyMYUQHvGSDvuDANKcq5NaR076qos+f7llnIjHtLE28sk05sKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B20606A695
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B20606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso449744066b.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=aQXsbT+Md6UoZEjxjIrJyZQrvAww9b5nfEYC7aSz5UQWEI2dcTWYWFU7X3wNenZh4M
         E/6Wd0ADWG70nSGbfs+0uTWLkWKRhQ5lwV2BmwwuwSNSdpsAV+vM8EXQZsWVAQjlLpaP
         UWtBHr+6P/fzzgFWsv1n6faYHjmjRkyO6nBAuAqH8RKePdJeUVHwQgzqPnfJz0VM9QBD
         b3WVhGoFSK49bSvaRZZ4XUeeis2Nbf3G6n2L0OD9sK/IsV/IQfLKTEoG1cbBq0OBj0HJ
         lxygNXLxi5vAWKTbm0gnPSyo6Ll82cnDhQ4tk6JDm/dOei8a25Ea4Tq/82EBaFQKJaXY
         vjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=2kKezqzlheyuofPJAY86/KT6Gp7RL/B7OvbB2D/X8JRzX2NC39E70I+LzUNby7Eml3
         2RMZ4P0k+WGWDDl0+/f50eQURqRc1azi2k3yKgKGRolBg2s9v8MOpRHcTOps8eZpj6oV
         kxIm7RKX/iJ/t/FO0vKSV72tWvfMnhBM+qW2tNBWosxUm8NPpymfVcB/wBkUvLfiCxqQ
         4yV2aW4GnSy8YWFUzWpFYK5U3LBFLQ4aWNmADSza546OgcSTyclpQb60AJbcQd0un7YH
         8bu2aXugT8jcg5LvWkMDgXR27LJ/SuVUjCYkjeR+EODD+AxxBpeBShKNLOBxg3vqQceS
         F+jw==
X-Forwarded-Encrypted: i=1; AL+hErFc0vBvM4fFeaq7Y6JO+oNb6vMNZHfvoG2/rrnmCFsEWACVPuuASF+4tH96l8NBoHiX9eiJQfZe6dR2@vger.kernel.org
X-Gm-Message-State: AB4q+uEy86gWHsdA5tLtTMJWFd5lyRqduAzf6+WK/+VmD62EFOSDxZ5g
	2HEtyG62oyXAydaQrgOZ9rUof1dzmZds633GB+NHh4zV9SE0IkbIbb7x
X-Gm-Gg: AZFdTZdF7SlNxu361OiOuLP6qPz3TQHbCvSMokuKAlAWmzNhMTaBemXP5wupoOSp20n
	LwhymU8Doyg+IbtFk3c15aEKL6mdtuv6sd01v+lWzQZJfMeoJaHqbzju6fMUdUD9nAZks+/7bbc
	McMtFn6aSYGcV3jXNudRxYjWciNDXWGZYX/f5zRXgsjA8r+hifmqVSr7bBbi3IABF0Qcho6Q/lH
	MvdtZVWE27jJDpmeznVva69V70jiBWgRrzHTY3A8INt+B/fYZgHPTDsvali82BIJuFuNNtRAITy
	AHxX5l0elYc1tFDs8EkALrxh6ZrMx4bP/HRvI35/NcwyUHKwDoz1+7tpwe3NzLlcl8Nmppk7xJS
	IBuft/U57tXMlbUskK7tprsmjEZQbQn5CtKpkOdOmUEcoDIIDKrSsoxZz1IVjaZhy75Z+wCDVZx
	8dobZsav2+0Uz7S/d82xNty8hqA0O5rqXjYaxkb1svYUggSn4j55ctrwaJiCNL73Ro2xGHGMT1h
	xwOd7ynOdgp2X91eyPqMSA6/SQ9Hkwv9hp9Chpna4XAppliaaITQ7SXR/DWHaeDtvc6PUPSROSZ
	q+yNS3JSf0iKsRTVoa9AmzYRuA==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alessio,

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim
