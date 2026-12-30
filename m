Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668370;
	b=0qrQr1lknHMZbzqap/geTfq8agY0FGLKHIN5e//Gaeh52htM/MOh9IOWPpot2znFW9Mz
	 gKG3+9GZTzqiXtj2fEzRDijxU4BtzLSJCr6Z9DH+MKVD5/A6QcFrTXhtJdHObFquNevm7
	 q5j0pjk1g3/j5yZ4YZ8LQSFSmzaz9lDTUzZUaUmS5FKMddE0JBruMdPavAwFgpD4VN45u
	 Hlm0BkJnxCPq4UAMxmfPWJhBNMQfY67BokbmXDdJUG9LFt/w3/OuSYpvf1uwFxPw6ash0
	 RkTyaQHsc0M1VQWpfuLl1hNuNJgsalJOe2tX9xgvljBYpQAUxpVpybyKOr+AGHTTE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
	b=aeQMEvJP+WH/QQWMcx5j60dsHU6f7ZDzxQQ7M4aqipErclEoLsoFO8jXk/9+s8Fl/DtF
	 CyaoMzIZ3JQL1TUdLy26fMyjB7dIEU5puYneNTrdMPMrzPknNpk4pMQqDCupicIBUHZLf
	 OWFep1u1JRplfWO2fJAPPeUf3wR6j6WPdCWFSzr8UYEQPWjX0mZ1qTCY1LJPjh/YUtyq7
	 BAA10hZPjnJ+GmMoYbmqr5D2VqeExsRa4TtUiv1XynHa1Vgx8kYTVcz3sEJnrQ+Tztv86
	 D2WoiMKa6KHN8nS3DC8wWIT4yxKUY5TTDvyYV1U5TXFt88er1eyUVxL0HdE68IjxXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52BB606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 22:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924912b2c25so66138176d6.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668368; x=1799273168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=xnlMD9rBzolb8AvW9pdk4ojAryCuKqDINeQ91S5T5gPKfDhs/0pyXbmpLV0RZw+tnR
         gmsMVToIr3eeebgqVWw2ed8y03js13zvbdcrqZ+wZ8ONQhDJucHhYpuMeV5dUCpHRtO+
         lPI11DxO9rUSAp0u1J/VqbaWWrLxAwbYztEZErgxs7LaPhlDstIIAAl4y3yPsap7Sst9
         msp8Xyp9E2gjnN+4w9CzjkTrTMpkojgTbT3U52gSAGNL6FBLPC3c89xqIl+5HYwXFra+
         O3RFtr1PYGxDnNFiFF2rm9MwwuQiBKJejcEuqaDh1SpTcB6cyarvwAc/GuAHp5kI84Vw
         o+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668368; x=1799273168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=XUWgjE3stY5EEFl3EAEiszZrsGFa4eJPVtPGKTo4akTFUvxDSDxDgi4BgmT4Omxr0F
         ldVNF+KP4vjuhnooUSbDd81odKt9Cw1jC85a7MNlv0rxJ18IJDfG8w5VyIh2Dg2utrY5
         5Zg3tw4hSaI8+RaKYhNOw0iCup0YJXzi098L3NuRdpd3B7LUe2d0TjfZBNXu/PejuwhK
         cnghQriXSHaHKN3qD6M9YcauZNTPePezLF7QGJP5GjKeadXU7ilLMmY3ZXM73a4k3jWj
         Z+bV71Y2+jEX/jNL/x6YSzGsGqDqkY7XseXfItzDafsDWBZIVF+EI6T7G8PI+nmsptCg
         90+g==
X-Forwarded-Encrypted: i=1; AL+hErHwFimChWER8ax6+SoLyv2gp2FdUdEHaWdD3Ea5kWSej+DaEjeyvOFgZfqNSFAfyvjvf23wSGKbGiW6@vger.kernel.org
X-Gm-Message-State: AB4q+uGDS2b366ReZbOwFKS7dRzTeYkTnr/qT5YF48EDt2I5dtHZuVRb
	AzbDkgaUsXuqx6f0LSKJ7ftFwoyCirBt+rXaq6z1A+n2yx0ghnuPJh4=
X-Gm-Gg: AZFdTZfgqBcUhcGem8vk7ZDT7fyMv4dY7PKGcUFiLvPT5zR4CS+yZezdcjUfcqbKMT9
	c6uEXwF+dMBdTSuusaQMN+JJkQ0bMvVLz5UpXu95ia5XUIqvThSDCdCjhDXQaY8QIJo9I0n3Wjy
	S3x3jM1mVq27Wpuoi47et5sPBeDYKlHjE27wlTyeK/PleeztXbJb+gzxSWEaZdLB0EOv9+8cgCj
	fxh4LCC64NiiupB9UT0glF7Oj8aUM0p9zzpJElavGeu9fkfG954uN1FgDO9S5x+NoJ4aBM8Sq1h
	42+6gAPR9EcjoP/Ibouk6mt0VjRfnP0aJ4QTFXicFWydkhxnAlh/60DNvyZ98l3SExKAPrLP/dA
	mHD7Sr3IIOA/s3MJ04a3zyPpaDxnyZPiaCTmZ4XZgnpqrJvHn2T4MYlI54Zbfe7U35noo8G4cDR
	d1SY4iC6IwHxkpUmVlTI/ePpU6RW7DjJqLgut5airdJmJ3oa+1yLByKR9kPCCukXurrtu0Nfq3c
	YcLHtWFZdaLLjtCwv5X1Z/dJq0nVGLVzQ8cxnXW7Hfxu2HJ3fO1013bcv+G27Px9rz8RGaM3fun
	dHLDomC9Veiu+WV2Q+x5PPBjiFOx8qVfOyuDLtKtm2bl0PpL8Gq9Ddxo543QxMLB8xNU3EKpalx
	+mhhRrAX1Doapf2kM3/g=
X-Received: by 2002:a05:6214:29c9:b0:926:a93a:86fd with SMTP id 6a1803df08f44-926a93a8716mr9270046d6.18.1798668368393;
        Wed, 30 Dec 2026 14:06:08 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:47fb:cff4:1d20:4f29])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm250485486d6.12.2026.12.30.14.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:06:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: hekatombe@gmail.com
Cc: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220604.549158-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com> <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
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

On Wed, Dec 30, 2026 at 21:55:10 +0100, Troels Vognbjerg wrote:
> At the very least Asus' Zenbook A14 (ux3407na) needs the same change
> as well.
>
> I applied the same change to ux3407na's dts file.

Thanks for testing! The A14 uses glymur-cob.dtsi and the A16 uses
glymur-sip.dtsi, so this affects both packages. That smells more like
it belongs in glymur.dtsi.

Bjorn, Konrad: unless you'd prefer it per board, I'll move it there
for v2.

Troels, I'll Cc you on v2. A Tested-by there would be very welcome.

Burke
