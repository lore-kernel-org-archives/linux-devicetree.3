Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824568;
	b=Z64cvnC0qYsmT9DS9gstpoYKLIOA8bQaafev9rEIAQpcZslJNmwk8NPVCuYBb1Tox5as
	 LsOpzAdMo3poaAbJcDpBY38TmC0MCjOuQ8UmoenmL/EKZlBrY1MQc6PJmI1VxwemXkNmz
	 3hxgpIIukAg91Bj18uxRXkOgag6HtOs15pz3vW03iIyVOHrtthTpafgg+f0TxXhlntKz5
	 5yysoFjOF55W5xhG+YR1ebZ9WUq4uKcDu1axj1D249VtEogr/700aqikJBsEH66FL9oki
	 sne9TzW3OzplQdyMKDiUBE0FOvTsT5F3enoqXpYluF8fzrGaFlpYOGcbZ4vwz1dnDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
	b=AVWsLW48qapDYcOCUOuddigdc1x7Wse/f4eV903afdG2tPAuDe8QXjucC9OCb14IA22n
	 JEzz7pFxv/SqWHNuK4RLG/5BH3RiPpHx90dZ+Ujg+vXQOrO9p4b3y+3NMEZ1LIBhdU6m6
	 Nb0f37IPM60flRyjipaX/WE7RyPbRqtV8DxYodAAJ/q6MfSb9mNu0mBc7CN26epO266NZ
	 QuFX9upVnEeUjSPMWeG5mPUPCPnGh29+3I/sEfNn4AlkgJrXVQA1fjQtn0whfW9qmwTDV
	 LGQLOrIDc9GAzEndh92eppDHdkfH4ZAb2TiSXOZq+NL0LFOqZOp9goX71cOkChc8QWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=etGoYgLc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F91606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=etGoYgLc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so9270775e9.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796824566; x=1797429366; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
        b=etGoYgLc1v6umGdA0WVtATcxW7+MpF9RseEPnumxMfYdV2W0/0HUhOCnBZ8vCZkSgK
         TqvpTvJ7xN0rvj2G5UGTysjlneUCAjRERk/0+vW9vwuh7N1jHOLXZJd+tZGOYQYjH3r2
         kj1X4sieId6dPW6CZeVxKPyLWGzbrDIsBF+YkVA7NMchgplPuteFXjmmzIHIjccWhxYB
         RTLQkZFF/GSncBuqaCAfjkMmXUbjRUb2fUfBVWvRvsKq0uwxFcsVyHp3uBmJRnGny1qi
         IdemOUru0lOyfsfuv7ZrV7qnXvbs8MZ+TI7ktuyGoNU74i2QJ3/obp9TnA9X4Nn1q1WV
         ESdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824566; x=1797429366;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
        b=Ngfh96DLudUy6J7sKTR5R/HjAIdqOvmMkmyXmr4+os+nh0Qcwq6pUaoUIRUMVFrLun
         857WBtZlIjVuMaWAgI2gvc4cxPeyEZPc2dyqUjUW+pFMB816XmHqkK+kdPfdUpfdi1BS
         OmpjWG02tTO3r/O3ihiw6Fr62PbyLG5Z00XD9v16s66+U12ylXie7KN74LymOYMS9NyE
         GMHZcFd4Nqg6/+Cb7J1H/Ctsdm0Nlq9omsUR0Mmx1pyiyM4YVqnyDxr9zXHrMq5ye7gO
         uHBvxEkd0Hydd6lOT12kVHrbwMLIHinFZ0xD7GE8e2dbD8H1JUh/Nlv92yXvzdhgCarS
         56nw==
X-Forwarded-Encrypted: i=1; AL+hErHGwcnwe95wMXikwT3j1C1DYLeGaPoZeIJndVddoHv/O2LgE3ceEx4LWq9dJ83r2Sa6WKMiKE7LSAgH@vger.kernel.org
X-Gm-Message-State: APuU4Z/w58cZUIfOnzx8AUd4YhKnv3X8CmGkl8MRvjldPtRji9KKZzof
	pQBLtuNhaap0FPUz6GSy+8IVqkdTa0xlHVs64s5MOgcb2P5RzH/N3uVCneaeHhqhlw==
X-Gm-Gg: AZFdTZd9krZBoXUQdKsto96YH4Ut8pl4bgx0I8QCK21+moHID9fUNurKIAxuuL31dlA
	xXSQoRrICRbAT8eJ4RyS8KWeJHrEvU0e9+h5wZYZie27SS183xKldZXZdYp4IcB/+3UG5cLL8Xp
	kNvMBLi0K8zaue9z/IFDBIDbG293tb/utxkb/kR4ZBlMEJ+lE6WSxWXag6JF7Gj/xwrzXkxDM84
	8JoMASxxz+GnazJqO2RHX8J/gs8HW39HPPzQ/mma5/5cIIerfQW/4HZXqIypl3LV0QwPQRDTUIB
	fDBrK9kAu6qpsJXaZpj1tSdE+Jx/29CA2Y6laGhSARWbQFlaHzOrpk7DZ4zK5trwnqCuUX/2Xgv
	Yae72LYe7ULLs18LTAUFqOHf0Wd8aXa2jjCmbpaNsbr5khkFgTpLB5hc10kAv96ckQsoCeGJZcv
	md3Vt3sqOlskrRSWhIdfB95k/XlKL7fL6aO3tfxLM81sJnXsEkxMP3nuFlcshVig6VSDoEkMH0A
	nw7TxJuhVUouvNwUjvgTZwmA+yQGZYgSZ5AI/VhxNGUamwJTsvN+nIoaIA/oK+TVJiCp3YKC6GK
	bgMkKxEEHuotzT5vSep976lFSVuZkDnGwA==
X-Received: by 2002:a05:600c:19d0:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc0ed48d1fmr50505435e9.28.1796824565902;
        Wed, 09 Dec 2026 05:56:05 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm37284655e9.3.2026.12.09.05.56.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:56:05 -0800 (PST)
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
Date: Wed, 09 Dec 2026 14:56:03 +0100
Message-Id: <DNG95D3ZS947.AHUB22BVRBN@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>, "Michal Gorlas"
 <michal.gorlas@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <d5596001-c5b5-4862-b42a-4e5abd3d8a02@lunn.ch>
 <DNEJBBJAD3BQ.36602C0D95YF9@9elements.com>
 <facbff24-b14d-4561-80a9-a14e3926d0ad@lunn.ch>
In-Reply-To: <facbff24-b14d-4561-80a9-a14e3926d0ad@lunn.ch>

On Tue Dec 8, 2026 at 11:14 PM CET, Andrew Lunn wrote:
> On Mon, Dec 07, 2026 at 02:28:41PM +0100, Michal Gorlas wrote:
>> On Sun Dec 6, 2026 at 4:26 AM CET, Andrew Lunn wrote:
>> >> +	/* For phylink ops */
>> >> +	struct mutex cfg_lock;
>> >
>> > phylink does its own locking. What is this actually protecting.
>> >
>>=20
>> Thte MAC configuration itself.
>
> So please correct the comment. I _guess_ this comment is here because
> of checkpatch? It want the locks documented. You can list the
> registers which are being protected for example.

Will do.
