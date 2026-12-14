Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231678;
	b=u7psuJ8juejp2MsfCivGPZImkKj34ltxlkemRN07JLqRZhywnOZC+7uMODvFGvfOxaMv
	 9pAENGN+PbaCWg3x8U6m1aYptHh+Qr91EWGtj9+uQ76AC1MDDhnwQxdqQkJn5HK6q6I6N
	 sJP2mp06fsJy1ADi9oR+qrX+4DWdxhQKJAf5GJgDB9tPdQrniSPkFAt4GGt0yW/PX1AB9
	 N9WaKjHA+iwypmUTEapr5O2a7sThuhreSMZvHOPlvEk6p3L5tlfarfLCnCJZLJS3+MYbv
	 epuHtyWoFMy1ApvMklqspV8tKHSRMhC2BtDsKe82hVyDMcf954xR0hiWgwg4vuP1N3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
	b=LQLCm2FA60l6PI/SBH7D42G4ALhrYVFHH13Hik2AUTXyoqbZHJ5sGwxhCueoUkanZV8X
	 fq8MPhwvbjZDpy2RodTfvJU2bzATp1Qx8d+G6yFI0FaJqH8sFs1NwcmTSF0R39gNBRrNB
	 5UyK3CRKRxTKgii87enJ3W2Jtj29QyXDLiqOmklFJ5bNJoSDyo9cj4HvCuYWjXjMlg619
	 CtcuhZrokXAcgyQjFY9dU6rSF5krI43bxEA+1azjylyDqkWUrCUhHsvj5e34WisquIop1
	 a8RFapv/ffWThUcgDV7XnJdM711OUI22/68k1h4ntiQxo4tYa/JKjql3TcaqGMr04/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="llob/f+N";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C479F606A33B
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C479F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llob/f+N
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1618439f8f.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231676; x=1797836476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=llob/f+N3o9TYIWwOT47Cu6UbHJ28x4hSIZjYeP6a4z1RsQE5tvc5OVfmrhpdNviiU
         D8CrrcruSrb6Xjlt0V48AdCsHrq+HRC4Zpjnfh5L3naN1BF5IGacn58pjdfANVK1BsP1
         +vUlzr89DpcYHONUxhcLBSXB9BsPzcw2pasz18ypYXzXgaFHfxFCPpWEWJ4YHdg6lJNo
         npOsw9V3wDXPclRtSnO4LxkqgcbMKWhVfBd0wY8EW/QeFM+eyM/9cD4kCa/uiKpyhyN3
         WkeIR+apBX0o7a0iOtxE7RErTkaIOLhldrQ3y4/TWzF18OcMGMPqZqj3hF+4stg3atIu
         H5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231676; x=1797836476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=1dOLsyldbQmvHKugJIXbOwpxYBRD3w1OSgJl6X/rv6e6Pn0YoRZ06cHegEO7nzItJx
         sR6WpFKaZaNfHVKUVPRczjRVwz0/xl6I2oBx4IBUUIvMVMqPGhU7jSX7u10f2fTHx4wY
         ALaWB51lXMmXr6lD3CKxp8lmfG0Z+BpkeKUuDqU7f1PR4iRRYvEE+K4WBYuwOk8G1iLc
         GgDycRu4SwG+pOwVy3PsrmtAddFhf6PE2sP5PAX/F2x31qPnr/aqXnF6T3s3Ich9DxSI
         CGBnnKigQv6DkwajSkcZiQR1UjngnhCVTE+3fqu1y1Yn2UioyFAY1enC1Mf779jqtvf1
         0mVA==
X-Forwarded-Encrypted: i=1; AL+hErF6yjcVrdUip8QVbJl0QvgyuZXuqCL8L+qYXGiWGNo2lo/TfncEC+0DqTEo2oOqXhStABR65FdoqV+J@vger.kernel.org
X-Gm-Message-State: AB4q+uGuK7mn6Db//Nzet0ubucEgBwrLjubwhO0AsRE9bTfxe9BDLjsT
	ns1hhRUuAtyIvbPnocTSQ6FZO2iHS5kDsD9Uf3wZ4T2fvTFg5DEWdpW5
X-Gm-Gg: AZFdTZd81kTxTnU3bCexi7ZidfC5y+9jsKd2y4+a7zJTVoUtyNtAsNffn/eEpTQx6qw
	VHDuE1EAPZvu4Nn7H/v/cZjJaDKHIdimrvve08TtLRG+dOC+Z+ws+6nuCpRkZV7t6aBq1zrLoj6
	bvrZuO4rQgsdGuZmPOddqQHqhA8benkJNwifgm8tT5YsgvSF4vgLo3ITriX0vYU5U3hcihTc9nX
	UiH9HZtlyLO+2e7MtjBMJe7QPAEdozVqmwEuuo5LTSWStygYRQ/WvFqcXTZv+Bqrx+SIeW9HPsH
	aDorcSh0InESN8o24DcCNK5RltYLWodhOuN9ytKAfTLqoyxiAnjeFmvjuu0R2bD6rug/J+PEb+P
	l/6npPPMCExGaXauU1NWHdkHvx2Q3Umhoi5OupA68w5JyUYabwiXc3l10PPHDoW7m91p8yN/FQ2
	us43EzNLpnQtZoWK2gfzZEfT+zKppaczerQdpIw9o12Y4k8lCnX34nORWs2nsxu8S+H1SoGjj4J
	phWcVGTtZX0O1QS2JIAcWUm9Apcwu9/dJxctmCkVrHZ3IQhQxCUqdWa3JBdEAoGnrZQ/2Q8zIoD
	Xsz2B/NeCyG0MRlcJmG/tZj8SPnL3zznn7IxxpYIJ5oi
X-Received: by 2002:adf:e013:0:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4e4e4bf3e13mr6840715f8f.22.1797231675944;
        Sun, 13 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm8002447f8f.26.2026.12.13.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:14 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Mon, 14 Dec 2026 10:01:11 +0300
Message-ID: <20261214070112.1262511-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233612.183712f6@jic23-hlaptop>
References: <20261213233612.183712f6@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:36:12 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> Take a look at what Sashiko has called out.
> I haven't looked into any of them, but there is a fair bit there.
> If they are wrong, then just reply to the thread to say why:

Done - I've replied point by point on the 2/2 thread. Short version:
five are real and I'll fix them in v6 (the uninitialised cdc/base
subtraction, the auto-enabled IRQ not gated on ev_enabled, the
IRQSTS-before-IRQSRC order in events_on(), the missing synchronize_irq()
on the teardown path, and the double runtime PM get). One is just stale
changelog wording I'll correct. The last - pm_ops omitting system-sleep
callbacks - is deliberate; I've laid out the reasoning there and offered
to switch to force_suspend/resume if you'd prefer it.

Thanks,
Adil
