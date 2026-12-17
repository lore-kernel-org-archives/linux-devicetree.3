Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535566;
	b=3e0qj1tROJd0DMnA3kHQSgVs1CdlBv4Rd9Xt1vOOdFcnicZlWaBSwQbikCRJJwHzgKTg
	 XOhg5cbZVYnptmCWxgO1jqEhMiPIV7ftTprTQ0UoZ9SlkTUQbwzaobJtnIp6O6C3K566z
	 7zLi0zoFdeyDfmifJpM9FKxkbvnSRmokVFiwHSvC4UbHoscGd4hVyV44yXkrB091CYapX
	 GZ9Sw8Gnp7tD9wgTLCUiX9HMuih7A1w3ITCwDNyKEzuB9lY5pwjPD8kJOmHKF/mll1ycQ
	 9E3j1/NAVdo0/P7KjHNCXt4uD40QTXF35yIzZDCNp24K19uF03RDh/r1fwhEDlyEw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mhg3NcFaudpWtjO7WV8J/p6E+ag8XTCyh5m3RKE65b4=;
	b=IoxKHg1uFPibAlPBVmVQvscXilP01Cus9Xgi5ySDXzPyBf3+0U2aSrzIARJxW9Fc4dFR
	 oBZZL+t31zefke8FtleQfNUZrcFioXF5srtBg/eoYH2kOPmtEl65VhHks260xwF9IV4Ih
	 0ayHnw+X9HP7iy2uCgQC6Umz3SphlMjVpRuuBz+CnUuU7WOF/6hXk6usYovm70luAY4lp
	 GX9L/igKSUYOTr252o5PTlVKUZJvio9LOx316Mzg8X1//ybGf+zQz1Oex+wdc5+/6adc/
	 ZdqDgh48NQb67JyDZbi5yDpYMjDAUGWVQqIZrVJW7N/vhYlrK2w5insczosHr6KzuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjjJzVkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D8D606A688
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjjJzVkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8745E1F000D9;
	Thu, 17 Dec 2026 19:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535566;
	bh=mhg3NcFaudpWtjO7WV8J/p6E+ag8XTCyh5m3RKE65b4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PjjJzVkEvwWh2XiXTOGEjBjU2H+vXR48F8OqxhZvLJhJnmslWaHOiJdldwFhhKDPC
	 2+3CinMpo1CuAcuReep/1nliXcaiRlfgz7Ofv3uZTH4dk29zC5+p9f75oxLu/7CaqA
	 eeIa+Fqzcs9yWL6mAJIjN6sMMDAz1lmO2KGcLoC+PdzoTEGz20veq/x4ncviYKKa4l
	 mN1krSYWNDgLKVesl367bQfuWNJE55vDjop0Pd1vS1bc58eZJfE5Zo6dGdH8iF6I/m
	 LlKxyrfjwgYoeXBUvkg3LPOBi673oWJG0XEG2P3ebhEnCUz3Fl/bEkWrvAAWr0Ugjn
	 954wahdUi6MTw==
Message-ID: <sashiko-outbox-276048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/36] media: qcom: av1e: Add the HFI session command
 packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-19-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-19-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: qcom: av1e: commit message claims HFI buffer types are
  added
--

commit b82aeebbda0d77c4a9702e7413f5b8d5c912be37
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add the HFI session command packets

This commit adds the HFI session command and property IDs, struct
av1e_hfi_buffer, and the packet builders and send wrappers for session
commands, buffers, and multi-word payloads.

> Add the command and property ids, the buffer types and struct
> av1e_hfi_buffer, and teach the packet builder about them.

[Severity: Low]
Does this commit actually add the HFI buffer types?

struct av1e_hfi_buffer and av1e_hfi_build_cmd_buffer() are added here,
but the HFI_BUFFER_* constants are not defined in av1e_hfi_defines.h
until later in the series in commit "media: qcom: av1e: Configure the
encode session".  Should the buffer type definitions be moved into this
patch, or this sentence updated to match the diff?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D18
