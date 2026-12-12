Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073554;
	b=XaISifIk+RCHQwsc6z4BBbxNoZyO5WJlmDVhfGXuqXFr1E1TDl50VMlytkL5W80vJqgY
	 eQ/RO0rpTfV+fBbH8D6Y3NJCNofbuz/WADzq8oSJNQOye37LXt0tqcshbAwipX7a7lpGC
	 VRphMQOsczyI6/EVzw2Pn3JewCZWWw1MDPvuX2dKOr9sc7ZQ6kbuIGyD4ko0IIsUhZQ+S
	 cRjCv5UbTmFMF/mk8asvKy8y4SInUqwON6UeeBJ8ebKBDd+BfKtKDxCVCtQplnAiyMLI4
	 HgCexVoV8VeN/Y6vi+N50HnnbQ/PxTiQiPXKGZhZLSY9hyPVfe0s0r2nxzK4UE1CP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DPsPCgD4Y1QVbt0uOj0Zfwws3pGFcDIJLQQ37Hz8DAA=;
	b=s28rtNsIhQwhPLyIU9h2QcvRcoCzy9ykVoeRfKN45ftM6Zv1psYoJoZk6UsFKuAtKH11
	 yfGeA7Safgoe9pMbaE6bjFnc6S+wa/BfJW0gFJW+u5HRC8dzmpN3ByZF0YkOJnG/+07uI
	 bZvIRGk3kT+d64UkqXgMUNdW4A+zxDJwyEu2Ca993EJ8fAIJI0bpWSsQ94WBv8ye9weK3
	 IfAzeQom2SRTtBXbxwvXes9tHaj+1Q9uDJW9511X50qXsxyGPhEnLRNK3B1j3ocSc+avZ
	 4sBuwvOxJn3nreOwSIxONCrIIEMTVc1Ay0pT9eq2hTeIgHnlYjRIRgPWDDdf+HEWQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sbcdb1Lq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A87D606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sbcdb1Lq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BEB1F00936;
	Sat, 12 Dec 2026 11:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073553;
	bh=DPsPCgD4Y1QVbt0uOj0Zfwws3pGFcDIJLQQ37Hz8DAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sbcdb1LqrR+7aXxYfo3GN9JFNlr6gIHJwBDSyV3HnwNEVJoL4gACCGaYIWFENFqph
	 XF8zKPVjQWRuKMMirZNdV4c5CM/HYMwRTlAlwVDbq7szN8ImuiknJwKmkretqVDlNl
	 vpOh/ETJSOR9fiC52TqKjLJ9GB40yLQ03aP63kH+mgFaffREyljzedju/8KYxC5o6g
	 peIs7AWQHTSrhu5u+NRa0jpvvJwhN9jHRkn0ynyoGITNq7Y7BooT+pU9Eu4VKaYr/i
	 YmTlHcLiW6rbNj9mETbus/6m+Lm5QYiIEi3TaF9+QDa926fZ6hGFCqvQyWTHTWHiHU
	 8Ad9pfJTUGU4w==
Message-ID: <sashiko-outbox-265458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] arm64: dts: apple: Use the T8140 and T8142 DRAM
 base for the memory node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-3-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
 <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-3-54315d7a72ec@aurorasilicon.org>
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
Date: Sat, 12 Dec 2026 11:05:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: apple: missing Fixes trailers for wrong DRAM base
  fix
--

commit 131beced81648daf601538a6f0aa2c72e26b2c7f
Author: Ryan Murray <ryan@aurorasilicon.org>

> arm64: dts: apple: Use the T8140 and T8142 DRAM base for the memory node
>
> The MacBook Neo and M5 laptops have DRAM at 0x10000000000. The
> boot loader updates the memory range in reg but leaves the node name
> alone. Use the start of the DRAM window for both the unit address and
> the placeholder range. The loader still supplies the usable extent.
>
> Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>

[Severity: Low]
This fixes the wrong DRAM base address in both the T8140 and T8142 device
trees.  Should this include:

  Fixes: ccf16d328c35 ("arm64: dts: apple: Add minimal MacBook Neo device t=
ree")
  Fixes: e0856d119ac3 ("arm64: dts: apple: Add minimal t8142 (M5) device tr=
ees")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasili=
con.org?part=3D3
