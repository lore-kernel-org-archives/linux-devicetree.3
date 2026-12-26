Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317506;
	b=qR43SMzJwsaObmSPG5yzNolOkHzowsOntC/TrJgCSCGhASwDyccfE1QC8VqDvHfxGkGl
	 U1Q0Sj9LL6CesKMkuFeGZHv3EMUwWsBK7YnbjJ4cHtqUWdnF++cAe0PpxydD7hp3/KmUz
	 MjgDtaxkef5C0fv1fa1ZPvMpLqKOdSbSFpsS5Pa3/HoNjvlhB7+f9Xrrxs64w0cP6CV7o
	 xBXk+FACapXYtfnb9gZ5EZSwKuVbqUgr5mI38eCS9kgPf8KfLrSJ6T+k9sXb5axWSbcf/
	 QbxFnbdPKZaHjWV34O3/lUEk3nAiBx5tnmd7yEvX1st32LFTwbYdynuRBQ9/4gYPHXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ysNkPjnPZ+0rgRGek19w3YFPEAZpcTGrWIPMCZvXsIQ=;
	b=mUg26F6sXQLHPhsG9WC7rm9MbGxH81cRAk1ThvcqqYNE1P1zkYVC0OYMraTde7F/biP3
	 iKikeh7I4WkbZVaLRtO0x/FtiTJdHaLAx/5eMAaMfL+v+LmZi6MFHu9KeE2FSLodWvp5a
	 kPcL10LtJmBrJd78KXqbGHpDWcKpcMzaDgOvJtKSH9uZ1xeFvxGuW+jumjflbIG3VRE2H
	 MlDrqmclW8kuTQvKdX7jAyAMPa+CW/twl1cgALfqYcofFTpxXcN/T2aPOEW0PprWNzeEI
	 I/bEK41zfuaWzPV86Zz+JQeDwCNlLJH6gQ0FYRYYyDhUvYvFtz00zY3CVNcUa+a3Xpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRbQ4h4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8C8606A31A;
	Sat, 26 Dec 2026 20:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRbQ4h4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566891F000D9;
	Sat, 26 Dec 2026 20:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317506;
	bh=ysNkPjnPZ+0rgRGek19w3YFPEAZpcTGrWIPMCZvXsIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRbQ4h4TVzn59ysWC7NJajRB1f85JV54EZxFYxJr/PHFNmd6l2Dk+xfDGJcnu+SxA
	 uBr5caIU4Dr3TlpVF+VOOMwzcQN6kFvubqaLphrJuk3GiQdogZkv2YJVAtkTh/0Qi/
	 +dbjE5jFluUd9KVaLvbQ8oExukHggcPHxpOsuJfiDokauwAzCYhIm5RNlxKs7NKXg0
	 2+G1PBs6Ls02lS8diQqaakEhTPKzBJ7kMyX/WJaOnCazv8tZZx5MxUqwZdcFwV98px
	 3NiMnHq7mkcuBXbq6UFpG7TDhRT/jLFbYcdDxaoS8VY8oO+x3iiHRfWW8PNY1mU2xV
	 bJae8dCeP29vQ==
Message-ID: <sashiko-outbox-289235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: msm8996-oneplus-common: Set USB
 to peripheral mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-op3t-boot-usb-v1-2-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
 <20261226-op3t-boot-usb-v1-2-e1592444dcf2@gmail.com>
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
Date: Sat, 26 Dec 2026 20:38:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for usb3_dwc3 dr_mode
  fix
--

commit 0798a4dae2672dc3f094796cc7a62d89cc206253
Author: Vladlen Grachev <webholt@gmail.com>

> arm64: dts: qcom: msm8996-oneplus-common: Set USB to peripheral mode
>
> There is no upstream driver for the FUSB301 Type-C controller, so nothing
> reports the USB role to the DWC3. Left in OTG mode it comes up as a host
> and the phone never shows up as a USB device. Set it to peripheral mode,
> as other Qualcomm phones without a role switch do.
>
> Signed-off-by: Vladlen Grachev <webholt@gmail.com>

[Severity: Low]
This fixes USB peripheral mode on OnePlus 3/3T, where &usb3_dwc3 was
originally added without dr_mode.  Should this include:

  Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3=
(t)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-op3t-boot-=
usb-v1-0-e1592444dcf2@gmail.com?part=3D2
