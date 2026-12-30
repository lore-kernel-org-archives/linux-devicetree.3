Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798629542;
	b=Tdb69Fdbsfw6gUsJtA0ZLwL2i06miAf/pcV9FLvtZjI/GS93Bm1B7sebEAnQltjqrlte
	 PzaqXqww1BckqhNLpClanohQ5rp5iy8CNHK0NhaU8pZJW5kRvHn+Qhb85cuC9ElAS4Q8n
	 33ul43IzIzEDdHYAEtxtS5qg+cmDsA3qrNoapSxXw5Un5BhEZNa/QrpIbFqCH2RfmtU1+
	 igN7AnC2UbBDNcbq7ukCXJFS0r3QlBtoun+BgMzYLbMToUOSxn+ZQA9RQXRNPT9Qpq2yZ
	 4JcslU4fJK9z3i3Xqw+ErmlCNvvUJ6I43MpiF6Kypw9wMBs+lbwyVWBzSVcwr4zM5Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
	b=KWYak5yTrgiHV942RXfYpOMeg2FpU+M0uq61HSY2kk9JrI9HeGXGuU3z4FxEmujbrH6T
	 iUb+lnOaKFpx801dXdu8C6p3KzcIn3LtW4r3qmOocPyCNb9h+zzIBdWqrVV+fedjTdhHa
	 zeeLfheKsA+jk0iCAlC3xuxms0q+WBozb0epM/jfjiy3fnxH1oyMX4KumpUknacacgrO0
	 /NZIZMgzkkfN3tVMPlcGmuEHuAfstHrMB1hTwfqRw0ok3fuvgU/0kB091jTeCVgAd7q4v
	 3uqmqAW2sYAx72b2gIc4Bmett1HeimamRdKyh5ZA6f/a7vJemQAU0xrUIMjtZ+C/NXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtjFgvbW;
	arc=fail smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A30606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 11:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A30606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtjFgvbW
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f776e574d7so69279885ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 03:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798629541; cv=none;
        d=google.com; s=arc-20260327;
        b=N2LgP9I3SFkj9CEltGU8cu7C3xCBX4yGsOxRxvwDETuOXlyG/O+kWfzbQSRIqb7Ncd
         h6KfcOMf+BWQ8ranRBbzQ5GQn0XKnE8duzdbGU5dsfAIddMG6q1MqIYNTuY2aVHJziNO
         8VkWxFRhk/kzXWD1n1zPJv4Yrcz4H79wrgydXgbBsajhpvKVwQxEBM6iSK7TmpYtKSxn
         +gyjDs85fcz1E5AelBu9dFpQ2pVnO/WrRXslLRySVyTEAkFdTObztbg2mmlLHjIKhmQj
         yPvCm3nuAxyxTLoi5OhqCRYiEZ7eRDJpZlAyWDipq3vEoRi9y2pTSnI6vo6PutpmxweP
         PLxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=mGEK23Q5QXJb4fDIQ9+jfZOmbipdehGTHqX9AaibTmNJsGgjfZ4qlA2XNDOQawMamh
         cAJNDxLQmyQcVASgrIDinkmjzhoxaVeC7AJj/ttg3XyN8/pdRmK24pGU6H//2c2oN/Io
         3J/gyFnWJAzmp7ED/8hKsTfiH/Zsv9NBwUSedYOPFL0wjkyeQJL+KpdzaKj0+5u2wSOV
         HoZ3KTevC+XNpSY4Nfchx6Syuk+PJJOmXLUeVLy/zVPOBK9csfdj9h0weYfBHMID0KAg
         EJFyq7dTPTUCqgTZsHmBV6nbGj50UA7bNOWul1Z+jNsT6LsgTPhXcqnh/m4jLHNMLHdk
         rZ/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629541; x=1799234341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=OtjFgvbWavdCEE+R1nlqjqY40krBQNfTHIwbF3F9UdYeqFSFpsMF6IoE1ejeXly6jQ
         sGXb1pnhiGTPdauqO8fIoCqwe+zs2f/dIwQv+PVszTsTtp0Nqp9yroN+IUPWyJoW4p5O
         wKfLNdLk6K29Ec2W87k/xJC4SkbR0ziRDoa+W5jHbFkTrV7Z9EzZzp0ZaBmUdORuvWJh
         xmkfL5ZtNu99aa3Zq62hD4VGLRTDWM327mD95Q1CeIfeKd217OFenILIXYx1uFeZCz5A
         as3oOhOP6DOk9f0SYyegChc+dHpPS2mSedcFNysw2nMgD9FR4KRT0RR1mxIObFTZ1up+
         JXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629541; x=1799234341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=oulKcNU3+ITPjg0VR7KYFEb4K+zfGd2rLU7qTXe1a3h9nmWkpI06YiX5RP0PEsnYBH
         D+miuuzcx8WtF3flUA3KKTTWhMh2nieE0as8kCqU84WBf2cUZWPkQh9ovDnQVP0d52D2
         /I28LmNsAmaxVavkz7XtJ0tFuII571Ylsdwe3tKN/Rz55b4aVjBTX8VWAt9Z+TG48A+h
         nMxWrY7LwzI8xLInqR+E1JMSSYNDg/F1hDkNxSH9VF9b/qo0dseCanOAyH+BLHwSVicg
         QBv+BZgx6I4TAm7qQWeeVrkxzggz8l4VAHjtMdStpWxvsGZYgBS2s+RdHU2G9EpgZA0k
         URDQ==
X-Gm-Message-State: AB4q+uFQKmlc/P0YVBtnfDsSX63PHn3LZZNWKEQraMTMP8/O0L+DRcx/
	1zsSz+4xpBTTtQ9zfoo9EBZmOyFThn7btvV72ltf7kmzEnohTd+biL8TPT4DGOzPYz2ONw0C8fY
	6woqYcQPN9KaZVDDsYUgu8v1oRXnFVcU=
X-Gm-Gg: AZFdTZcEpmlvh0WdypkJdpN+zVZGIk32BxOVHy33qV3toSJIV/IRa2kWRu/6fLYEFCv
	D1/n0gKy5AsbHcQzWXdmsgdU4oNlTf4vew5A+lr0sF7bs1rtg0CIgxcdPJ5MfD5TNmFofX+lBlL
	j3z7AI7/u3O5u9OysPgIQtGym7NzupKBTfXXUAndeIuUX1cS0HmOuMDwImnlYMfF5tE+VWjQT1h
	ZuPA3hIbwu5fqUGPwk5RDNxq+RGmQ+GaYjJ2aDIpiO2njI1+4wtxiVz2IMXdO+KJGdqlhIGcGwJ
	Lq3+6bE/EelLGPpo02C8kVhy0kyz54ciy8XWrzqj8d6KMaiZNatk5o7SaUbJ/fqvOEsNRGR8yv6
	tSx996H6Z0TcU2loeMLRqe1HhZ/rm60hwvvF6QzIHIaDCAT7DKK5n7XXB8IKTNiAJG/UFPMuhxM
	gDl2nMcV5LtjjoDGogXmJsf6qxlhvyVz6k/hZH2kR2MfTTPcSaON0SBP+SBETZtbVFVS4gK2psp
	TEuKMepkC6QjsPA52s=
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id
 d9443c01a7336-2f772127770mr234956035ad.27.1798629540841; Wed, 30 Dec 2026
 03:19:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-3-phucduc.bui@gmail.com> <sashiko-outbox-292666@kernel.org>
In-Reply-To: <sashiko-outbox-292666@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:18:48 +0700
X-Gm-Features: Aa3M54riKWZYkvBnu8OQXfjm-nQQCYnJzlollvISkVzcncZvPpE-jPY7Y7ZioxA
Message-ID: <CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Should the Fixes tag cite ae884ae78a23 ("ASoC: es8328: Let device auto detect
> ratios in slave mode") instead of 45749c918129 ("ASoC: es8328: Support more
> sample rates")?


The Fixes tag is wrong, I will correct it to ae884ae78a23 in v2.


>
> [Severity: Medium]
> Can es8328_set_sysclk() check es8328->provider before es8328_set_dai_fmt()
> has set it?
>
> es8328->provider starts as false in es8328_probe().  During card init,
> snd_soc_card_init_pcm_runtime() runs snd_soc_link_init() before
> snd_soc_runtime_set_dai_fmt(), so simple_init_dai() calls
> es8328_set_sysclk() while es8328->provider is still false.
>
> An unsupported provider-mode sysclk then succeeds instead of returning
> -EINVAL, clears sysclk_constraints, and only fails later in
> es8328_hw_params() with "No MCLK configured".  Switching from provider to
> consumer mode also fails if set_sysclk() runs before set_dai_fmt().
>
> Storing the requested frequency and validating or updating the constraints in
> both es8328_set_sysclk() and es8328_set_dai_fmt() would avoid depending on
> callback order.

About the ordering, the sequence is:

1. Card bind: set_sysclk() may run before set_dai_fmt(), while
   provider is still false. For an unsupported rate, the new code only
   sets two pointers in the driver data to NULL, which they already
   are after probe. It writes no register. The only difference is the
   return value.

2. Still during bind, set_dai_fmt() sets provider to its final value.

3. On each playback or capture, when mclk-fs is set, set_sysclk() is
   called again with the rate for that stream. provider is valid at
   this point, so an unsupported rate returns -EINVAL in provider
   mode.

4. es8328_hw_params() then writes MCLKDIV2 and the ratio to the
   registers.

If mclk-fs is not set, step 3 does not happen. This is the case you
describe: hw_params() finds no constraints in provider mode, prints
"No MCLK configured" and returns -EINVAL before it writes any
register.

So for an unsupported rate in provider mode, the error is now reported
when the stream is configured instead of at card bind, but the codec
is never programmed with a wrong ratio.

At bind time the clock role is not known yet, so returning an error
there would also reject valid consumer mode setups. I would therefore
keep the code as it is.
