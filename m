Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913904;
	b=FC7hjz4RIRt2ZC4/NkRR9Apd9wpiqbw6YNgPrF8p0yX6yCct2fZ7CfJEV19D3J7/1ubx
	 PMpk5Z+tSOWy6GmCJCYyDxAtaWRgd90RriHsGMYRwhaaXU/E6uTwQa6h33xLfAh2eKr5S
	 D/BRsb5CHe3uV5TrLf+NQ/F3I4WIDUVsYvtDtNndcXFII8VSaoRPJFQPMBfo3zlPws/PZ
	 F7G1AD15HlEajbo2e3i+OuthpW6nXekCCmn+3UYdNZyfdx1K7H15aXAxlSreGYqSJ9UZJ
	 uC4iWxBzVbL5ESiOejO6queGrffu2+CR8lwE6qQH/aQtMZpeznMwI2ow+zLilj4E8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
	b=dXoHESD7hCqJ+k9aeRBy1mObcU9nqYU3lcgPZ5/7r3UvqLBJd3TKphyo9u/KXTPl4iHI
	 kVvWSbZRWnGpw990dKIymZTbsBPXSU6Ct8vDHuhTUoQklWPWyMTZcBvhgSZxbYO0Iy/Ah
	 FhMxikmLOBnhv96VaI+3kg4PrsRkUaVm33kizJbernUy7SBxdb+P+iRGMC/3hB1aGM++U
	 ka0t/7xsO3V7ZSv/zi3QFmdAdavpQR8/GIBRCbmSGm2e5ws+iiGJpOO6iHNIby8zsA09S
	 9WzPQCLiw0C8lCIn+/r/ZmgmJ85FRXsO8aqFiEKiiUGocaLarFCNhil8prk8Sm3UK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0FD606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1380919f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913902; x=1797518702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=PfEU4kEL6tbjPXhn1NRQpW5pktbtJMOhTeN+gijsOKWKln+rdf9EgLL9W8PAnAnwtc
         /W69H3R9pzZWIelogJs2HbBa07azyXQqqjhBa1SogUQEUZps0xFH1wR3frvDzlgksa/z
         TVp+D0bMi1dZDBi41Yi6HzC9sbkkChWeUHmLaBrSER3gySdW1ax/Ke6LYLnZbYrTKswq
         emTfTyHUVLE5HB4ux/0e683/dYYKjbu0DuLp5niQltNpd7iq22PMb+53ghfUrJksmRq+
         OW80czMQMWeQVT/miCsIS1tfRy68SOAlN9tjgsU8QrxVFkJQjX8ubsv2KAwrin0xJhup
         +rhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913902; x=1797518702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=taqX5hW6nIo1r1k/UXFCmg+cSBjewtUT3BQScpKDpXIzu7n3ssFH8Ftiq/Kj1eYbsO
         l56o3pNTiQoCYnxuqQY6HfcxacE3RmxvY4tAwISmvrBOJd+yPUgpg9YdPTMthbDujUC0
         aSjjox6MuN2I9DRb8pV6LyfYbrXL2M0BE67utBw/TVUBwF/s6w8oYodG3oizYDsKvtWc
         /BRKn3RgvQVzDQH2m8FCcXt9+eqJInYoWtea1TtjJ03Pfr7fKPyE5nhzfPuHB36TI7lA
         XNph49EAXKgr3o3FIXnAnZbYnieAndcQt2osuJvWWjMmUzwMslitdISyEmXfPjg6hRTT
         HYaw==
X-Forwarded-Encrypted: i=1; AL+hErGBDl9NtdiKnk2HZsB9FMlXseSFkm2wbiutkcn5U/QzgPdDq9i5lM9ipE9fXOSnjGyiMbN542+rVqNO@vger.kernel.org
X-Gm-Message-State: AB4q+uEmsX9aXempeRmp+klIZhku7ffel2/uEKwnKnnBaLJWwGPXXt6u
	HyVigasBtSNfK5B2hnLbYleK2n4KbtsCw0gt86s4iTA/jFlzJ6OqF2QM
X-Gm-Gg: AZFdTZdWbGg739DoSivXkL25ZbonQfqp9HiWFhnAEiQKndz+Gt/p3zO3GZ9dX1gTL0L
	8BZtpfRRXtksVHzzf0tSJlm4QFQivVAAgNI3Q5oXDzeYmnezdqPD1k0fkIsBfzCfoMVCGGV8NbR
	p18/Izwp7305rsXquqbRn17VOTMc9EHZXItHMjusfltzEZ2o8IlJCUkxrHWQjFDSOSvJd4OL0sY
	8ZccDl63p/w8akDHoE8PZVodl/cSGURoDT6lADn0HfeSkMLpZWBVAGbdS0jaDT72eNOoHLZlXNX
	X0Uxd4o7P9st9pqPxMFb3j9gz7HrwFvcKyAxlMuiYgLuURlh/N6CB98Se13sLi08zw8K8ZEEcnR
	Ky2tDcW2mUSWU1FZDFvpLLSWwwLfJ3aqcTuMQz/JisypFC+Zq2xe4YcDkL8ER1bgoIvnk+fdqa3
	ceI8STqvt+fh6HfzfhDaw2H4Mbs6J2RYbO+CsC+hK8CTIMIj4TDQmBV4PKlI5sappEn/A5nPEDa
	1LnZdId0hEZJDmItqCErvbnkkeKd7eGNHF0Eec0ZhX/1MhZj3kcqWBAy1VVPcO0Jset8f44eXTP
	hbJXmqU+b/zbNaOkjLpulbKohvlZZxvh5qFj4Nkl9RZwYuqHQkd31WoWFuovSqF1
X-Received: by 2002:a05:6000:238a:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e046db9c8fmr12638774f8f.13.1796913902252;
        Thu, 10 Dec 2026 06:45:02 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm14148046f8f.10.2026.12.10.06.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:45:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Date: Thu, 10 Dec 2026 14:44:37 +0000
Message-ID: <20261210144437.3847304-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261318@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com> <sashiko-outbox-261318@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 02:37:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
>   compatible

The binding is already applied and in thermal/linux-next:
https://git.kernel.org/thermal/c/07e4cb69582e

Stanislav
