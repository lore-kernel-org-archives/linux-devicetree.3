Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621132;
	b=xq5awmXPgKEMfeDeGH3xEg25EME8U90nVSgz/VtB30gPXfByDzWlXQv16VeH498Mf69j
	 O13/YVB7fapLdXwSYY4nHFXWicjNsU4BNXMbTeyiHQ9aKQVVuS8i/jKUydGLf4utSXM1w
	 EDcQhsvR2Sq//A3lNh07J5DmAk0cXCyFnFJvqbCbmAUzxGs4jENgVzyxEZOYh4ew2a4q3
	 3La5eUZwcr36nTOHsCVuaWS7ex5msK316dIu3fdUeYIskAUt8hU0j4XVCwOjtN79Ll/bg
	 fxyjFN06Z+7WvM647xfnxQWjtuPYNDNZp9Nhv7pUJvEOtdmXZa/AsaM3nWibVCpvoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
	b=DR23f297Rv9Y/6fkMv297OnkZfwdLUH4SIImpwwP1OAY/ro7k80hwE1aWzwwq+jfppAg
	 LjNwL9Bh7e2seqBrN6qSRWpAxqD6HLIwYhZ33xcfYW1jU/naMI0pNv/IPt/xQgWhGM9S9
	 16hkOL/RenNWuIg5nU+9C8Cbn0wYloTUnTFVShyF3pk+6qpstf/0vtXDgOOyU0R8myaOL
	 vjpQDP+bYSw0kDJe+fHKUxlCCdzCcAzNOTaZ5sheCHlLBH6CLxruRxEyIY/rXs2aFUT9B
	 j3KdKWcdze797IIFFlNplqfHN/EVzxbyGD4VxwPxFwuh8bqc40w0BZHhnIhyfDi4jvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9710606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9710606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1500878f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621130; x=1798225930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=BjimG2QuMrrE2Pk99mH5px5JT1c2n5270tZLLU5MF5Gbl42/g7eAXjQGOj9LKmL6q1
         o7ypa7M4KsCRBjvbCZToidbN/w1iariWaQhLJLYIAwyWYIWsDCw9nia8nbol6e7fhaKA
         1w0/cIMsNa3axm7M9pk6aFz3ADpwKhhLHDY0dDzxw5q1q+U4cTfYd94xQYrnRkm6VGd3
         VlASUA+pzHjRn4wo4EwZJDzj3s2SvBwWidZ9sgDgflv/51jKKsCaE81nPyN529XMVlMa
         nia7+SCpCGW8+S0j7JE15zdUNUa5+uzYfeaEp1soi05gKrCJLskU2hUeW2lQBdQAeiw7
         yjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621130; x=1798225930;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=dts9fQPTif4nLrpXU7x6En2+iu9l/bKFuIDqTky+66V7o3uBBCYyezFfPul2qC6W6N
         se+2QCiErh99oJlqPRs77cPVSIzezp1GGc6h+h+EttN16Hlm/mdYbH3Nt1i6moL248Yo
         4VNVeGSYVUD5FcOJ/vUNsEQFLi82x8gkyMItt1c6zdQ7LUSk9gAw3AYvG1k+mARhq1Qj
         ATWySTH/NudoTJEgwbbz6vp3sszqB6o4HkrY+2KT3dNSlMVg97Za78T0vDk6/P54t0zx
         2lV2fUAReCzOgR5nAAJu/YS4H29Bx1UWbCN4PvUXXi3g2KcNV5zFXBjgrqD7o+gzp6pu
         thZg==
X-Forwarded-Encrypted: i=1; AL+hErHX5+ahTUSYtfAl3hp3/I2t3gz7YnCNolsT+p8vouVEAAdeoJcM+Qbl6XLI41vux6SGtO7fd04ViaTI@vger.kernel.org
X-Gm-Message-State: AB4q+uGsxoXdjPfN90urFl88SUh31Se0YxZmu+SOANm2HbIuYes9vpuq
	JMIBRr5tkXC1bI99iRbzgXvqrzm+QPXN4F6PD6E650yxo4VeNFPZhHk=
X-Gm-Gg: AZFdTZdAffcVU06DleDnzS1mMj81bHUt0CvxUMUMP2xkubJGH2x5iFAaXni4IIZwoMF
	GvZiMnGoAhXqF/S3XEosy0DRYbKFNmL1k6YmFnVpTZj5uFviA8vOzauyK9RKHzM8F4ScnbjXQEM
	ZkL9NZ1Q3oWdGXzy2dCtooYN1+3PIl09u9NU2VhDelCNEkoPua9o0e8NOl7SZ6C+DBC9V8Cf7nD
	BILEzZiIW6Q0o2BbO5+rnz/C9iqValjSZdf/lkWYhw2tc/68XMbxjv7RCctoIHYjhBQDRWxtcU+
	+B0p2aSflMuFP6XeUE3QZuOhBlt+EK9eBtlR00Vit/+WOxRv6bTGFHJ8cZgxYbzLwMBGnol9GGQ
	e/OpQeR0MBo+Tl8YNfe5C1gwj8NxOtXkcGkpbdEjihjxoJw3torkzNgLBecDdDycgWFVYCulhCD
	GdMSSwNdgOdnr03P2lu86lcZ2t7mo0Pu6bSFsWGca8BzThWhHoRYhz4AQwjcRJoX51dbw3zdrve
	kw+cyTfDLLy/po/0iRxHwqNToAjZEW4VhMSuDCArihM74cNJ5fSwtSHJOMaFZdp+YSGg9vph01F
	qZVMdjb5nK5BhrmBJNRMjatUmYweG171Rc+GoVV+R3UQCV5w7WUZJrTUenoAnkxeuPPF1qI/GQX
	sA87hXGt0/wWwPaSL
X-Received: by 2002:a05:6000:40ca:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ed710a3393mr6151767f8f.23.1797621130187;
        Fri, 18 Dec 2026 11:12:10 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15050907f8f.49.2026.12.18.11.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:12:09 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Fri, 18 Dec 2026 20:12:04 +0100
Message-ID: <20261218191204.46658-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com> <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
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

Hello Andy,

On Mon, Dec 14, 2026 at 10:07:31PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> > IRQ core has a reference counting on a wake IIRC. Why do you need all this?
>
> You are right, genirq already refcounts wake depth per child IRQ and
> only calls .irq_set_wake on state changes. I will simplify this to just
> update the wake mask and call irq_set_irq_wake() on the parent line.

One update after testing this for v3: .irq_set_wake is called by
irq_set_irq_wake() while holding desc->lock, which is a raw_spinlock_t.
Calling irq_set_irq_wake(chip->irq, on) directly inside .irq_set_wake
sleeps in atomic context whenever the parent IRQ controller uses
.irq_bus_lock, such as on our board where the parent is another I2C
chip. That is why regmap-irq queues wake_count in .irq_set_wake and
calls enable_irq_wake() in .irq_bus_sync_unlock.

For v3 I dropped per-line .irq_set_wake and used the I2C core's
wakeup-source handling on the expander instead, which arms the parent
wake IRQ in process context.

Thanks,
Gianfranco
