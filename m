Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937020;
	b=W+naNzxbq3RSjaqT9Gz8UpjaJeI/0mDS3v4XKRCBUxq3f/WSt+jwO33IgoPhXvvh9bPP
	 52XNdMZ+ARyO7XnR1uQliIkD8YHn1fHPNMnxDuwSo7ltAoVL0DkW1vdWMq1W/YRMlZ7lW
	 2UgtmEeXqdnxi/uABwzwIMBIhhxdJEj3KS80RnxnAm528vx8SMOQVXB2Y+opX4jG/EFpY
	 9uAGJXw5ASNXFz/NYC5kJg7yXrU+RpZv+GESt///fxG3wtYoB6ipz8bYzs9OHtk4SMN+W
	 thPlZmDX1F8UIwqZnTH0QKQbAWIRiO16y8EfyFRoh3xRWwcoHk/yHkjHO9QxSxX64eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
	b=K6K1SBmapJFJyKgHcVVq9gDsu2GMUWBTqRp54Fqgg0HcOjZgS+m2HB6U3UK3Vo9qugBF
	 WXVzlM4FfwJhk3UrKFM3U6gGFJPY3I66oxLIIXxof9/C+Ki9QYr/1HT4wxbsXTW4y9liP
	 CMClQJoCspac3wbzCAvPA+84Tqj796JQuoP9FgPYszrx2zzznQ9/eIoYaVl7TPZoSoFQ+
	 o8/USTjY6dKMDg6BeDdGlOsrER4KrUsULyQTV9VY+Ec7mETA5tV4q4IYczgoz5qc68o3X
	 YQbtKGIyDKx3KGpXpZR5p8psjp0mPZj+u+5+cRQsQov1/zjhjgcVDM10mtj8l7jsNJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/pNzavy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBCE606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBCE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/pNzavy
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so581931fa.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937019; cv=none;
        d=google.com; s=arc-20260327;
        b=FjWCuq//qrJHdg2zyjAtXQ0A1MkZpCQVTfjWWTzQeVwMdVPsvpt4L2MW31iDEN9eh6
         oHQx4bEfQex9yY+OJyEtvSQcc2D6uwwvJzO/OwHXqPxoVslIuwsIGZV1VrCQGbDG7Xow
         FV09ZvRXYoTYvprOivci1GDZ64SsmeOElZSlB6h7qew96/2KR25TaQSQpZ+6aD7KN09V
         8kh/9zuQK9+UYDT1oYF66MS1ivq0reso9XFrRhRi7l/15ENopTlQygrwUbH3t0MPGCqI
         hSD2aT+HcKFq78DbeFBkWVNvMo8NPYuKr1IinP7edpfdQ3vDAO315ow9F+nfbtXRqY4b
         9TTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        fh=VK6vMZtZ1TeQToKEwL+wB7z2b5olOprUJ+xNsOLIOsc=;
        b=oWJITmRkB/ICBUQyzajm+9BfCA44SuMSW85VgdH8xJaKTr368bJKsoE9TMN3LmwSct
         9ligci8Ub4Rtyz3qulV9ZFw7RSaJfpDsCP1HeL4P5SPANbIk7+HRf347c1bJxLD12Oic
         0DhNoe+mH825XkKsNLlTnGpwF6qN4xVuqY2AWQAUZUdonTBW8cxPjVK387c/kEdux8qa
         Iq0J/WZ0Pj6feLGUk6w3JtUp5GD8GxI6i+st0nX9VmcKewrZBNIKJyLDplQ5FkBnZZqe
         a+fRX7p1jSBywupH6oKeL6JKLrAi8wMkTITJKiDGdwj3hbammjGNk2OdVJC9rTRjyfA7
         vwlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937019; x=1797541819; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=p/pNzavynpGD9YyZn4rihvSd9kw1/sbaOKsPFedMUxRsl//mQA0YuzeJL2UkUi8Yy1
         TDoW0iEpKo1eZkZQy8FgP+4pcnln54Qt48nt/ga+8GANn2Mx3aDXv93X5oxsqAjGkjeh
         VL//l2mtV+ECzWQBk/M0SFjmHNxES1Ilv5OsGjFlSMgpx4KsXE55IN2y2XYapK9sp4Zw
         woHQYSHWArbd3V410RfalrPOhw/WJmqSMIFusydh8gVo440WUitGJVM+Udc6FDaHfLTw
         9vLYQzsXOscUlU6wM/vfZ29yE5WFNe4aWz+Af2dzxOF3uiFQcZm9daw/xX+Z7FyiIFvE
         sz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937019; x=1797541819;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=MPs/sK4rDSa6i14HBaq6k9OedSsMvrxupiliSITckn9g8Lp7BaqXhbvcTtNXVsXBx5
         HKKmal5ns6MHViPMBOMEbnameLqToEeYqzAg3SF86bFra8rA/AL1qiFzOvYKLPrwEsxX
         OdLOKJybGoReafV6NHRDzDmOR7g8hRER0vVPeTIlpwfZBi91FtK9PM3fTDSDENR71PjD
         qvUvxPxmKLdF7Ke0/szLjf2VGqQxIInNHJEp13+9v66wOcl3/8OGROebZnS462PuCQM2
         iUIRBbHgk7siqTGGcOxLPAfQ+LOP4xekJZpKRdmbUhLH/xg9IaGRf24WcHLQMuH6+KvI
         W93Q==
X-Forwarded-Encrypted: i=1; AL+hErFyLMa4yb0EVYUFsi89GPpU+egfJFdXnWzGEA/bCx2nmCdgG+anb+G0DzJxMhORiLaZnEmQmPcC4sJP@vger.kernel.org
X-Gm-Message-State: AB4q+uFYCpLgqlx6W1VjGEjQ+5ApZ3Z4NtktG6+0qVC01bVHIEaBSIW7
	Wjxo3+xfdr8jHJiOsX1hjoUWlc257abxO7w+RZoJnCQyWUG8lGlu0+QItKIlexbnifYYO/uEyBB
	6vLYOMMvQ6T55AlnqR2oyMU1elEBpHEP0pAYhYI8=
X-Gm-Gg: AZFdTZfcTD168a3F9lzYqC/Yk3EnKZBpEH37shE1ldxTCyd+YujDdaNEcLHgp7YmsRW
	IHbDqvc2ZRbOzciCIjNNfQKBX05EhfCJh8sf96ApCWnaP06VGv5cW+HL3qJEZaCylLxpvs3ZC9w
	5ox/wwIUhaeyNVK5A1FyjcsQwN7IffEXQjTLU3DFG3B3fP3+2G8QQCufo/4tk2Gu84YRresS7ME
	VDDEVx4KHWVSD1iboD3w4hHjASkmbwAO/btM80/S7z6MGSBifN3jOI3sWX3Bh9tnGZyhF77gILB
	wJTWC41pXpjpFYLGf0nRLs5bB0gqrxwwtAlHNMaNIcKGlIoN7njap1islge4aLxBaONxGTjXpgI
	b+B8/CpvvAjFprZpmE16FV89DDq2fuuc82swV3BMf
X-Received: by 2002:a05:6512:6c6:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c505462de4mr106732e87.1.1796937018457; Thu, 10 Dec 2026
 13:10:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com> <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
In-Reply-To: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 10 Dec 2026 18:09:41 -0300
X-Gm-Features: Aa3M54r8Tz2TcJulIMqyhXRTDHR63FayAw9HAYODkPqjOKu9RUoD2ulBH7oQoTE
Message-ID: <CANxzQdEKDzRo8C2toWaWfQSXVPcqjy1knRrSRbt1Suv3sJKBfg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
	Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Are there any defines for that?

No. apq8096_init() in apq8096.c and sdm845_dai_init() in sdm845.c have
the same numbers as literals in their rx_ch[] and tx_ch[] arrays, 144
up and 128 up. I can add defines for the two bases in v3.

Thanks,
Fabricio
