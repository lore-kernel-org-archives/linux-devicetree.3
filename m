Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109040;
	b=YY5pqUE5sxO+w4dOcuwT/Sdhdn/aZDmXj1K/zbtC1ZGHEGBsruT3KZfzg3SE8W+8njAB
	 i0/5IWB4a0DF2+LggB6qnr/NR6RNi48mbPbc99WvaUrNFCmMo3bJf9rh3bvBs8H8zBize
	 B97G5eLiWjJ2FuJVm0kBu3zSx/bWuU5Wr8vpsLVmdRDUzzazFZDifYxs9L+Ri6Xm3+hNd
	 j42gnyIdXFm9w76IUp8Mbkb2SwuLe8n9swCiO1GaNaaZGdAuJt0uxuF4xri0AvetukFhV
	 65jI80IIv0MjLHMUJo4oGuzxGz//xQNsiFuUjezIegE3Szs0amYD1n/e1vTW0QIukqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rGxSj4wqrDWA8c9NSjzHIUuF5mCNd2K9BziMYtyLC2A=;
	b=oQL4ICsXcAqYeZos4FTBWA8ejpwvOw4PLTMPLztNBMxPDDQPdSPsbDLCwafTRQgDum3r
	 cvU4wMU/tUVzLK1c2nOVVXcpjszHjSWrgQml4hpne1q+fg10p3GX6KXIEc45kZdKByShz
	 vqck81UlRa4BeRjTc+WOOG4u8iWkSzU4GlfnYNReGX2YrML+qTQ5NXJC3MLihqk/V/eEK
	 iPCVn8Q5CHR4o1mMi1WsqPozqtK53z9g2Qu+cFMf6SmL9Fsf2Rr5PQLSs657XkgA/C/0s
	 eqgmhKncqk8UneZ8umOAqOv0CxapvBzjNg4Vu9yaEyuTF0OfbUMBagjX6p0uyKLDpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXV0Vo77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F2D606A31A;
	Thu, 24 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXV0Vo77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D627A1F000D9;
	Thu, 24 Dec 2026 10:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109040;
	bh=rGxSj4wqrDWA8c9NSjzHIUuF5mCNd2K9BziMYtyLC2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VXV0Vo77fdHpOajZGQ6Z6AbBZ0KFjtGIvPZ2gkNLCL11wwI6vkHsechzCAYekM6n9
	 aD3hUoqvRzc8HGNjTQDEdnQKARAE972V2f0Z9CGjqhiLcj2t2kdo1n3lynrAd7qw6d
	 /4SL78O21frhQuOdqeVSW2vIcy+edfV3TldWrwOtPM/MULnw1Q0RYwl0QSZngb992q
	 0RYIm7p7iGf9kzbf2XaMUZZK90EKgYJLBr7QLUpnZ0XlD10MjisQSTxBGevk+Dox/8
	 eMdurb3tZxk+eLBL6E76HPWwiQB35gaytOu2jJZ3rmYVwaiqsVTf6C1LHMv6IPZIte
	 wW+vlJjwyUU1Q==
Message-ID: <sashiko-outbox-287205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
References: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:43:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: shikra: missing Fixes trailer for critical
  trip fix
--

commit 7afef4c7b601f11cde94365a00fa7e1bb956280d
Author: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

> arm64: dts: qcom: shikra: Raise CPU critical trips
>
> Shikra CPU thermal protection is split across firmware, Linux and
> hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
> 117 C, while hardware shutdown remains the last-resort cutoff at 120 C.
>
> The platform thermal design leaves Linux as the graceful software shutdown
> path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
> Linux treat the first firmware mitigation point as fatal and can shut the
> system down before firmware completes its mitigation sequence.
>
> Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
> threshold so firmware mitigation can run first while Linux still shuts
> down before the hardware cutoff.
>
> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for the CPU and CPUSS thermal trips introduced
at 115 C, which can trigger a premature Linux shutdown before firmware
mitigation completes.  Should this include:

  Fixes: adf87a37cfc9 ("arm64: dts: qcom: shikra: Enable TSENS and thermal =
zones")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-shikra_cri=
t_trip-v3-1-6942a4ad5234@oss.qualcomm.com?part=3D1
