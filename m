Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260925;
	b=TF34j6Ndz4bQ6M6QwfIBc2Xv9LjDhggSYbiV0Zzw6g5EYAHVHGNdfgoxgixsR+5WkINP
	 wUyY6ioB9Ptll/FzTtOArCQhx/d6h2+1om64/F3/Anuupdz1bcCjGHtfzVoHnP5bRmNw1
	 JXFJ4cYbXV23b+k8FtawL9iG2CCUEvXQ8MbSRnITE/l7OvMyEONspcz7zguckVsYm4ekP
	 ka5NZimZB2k1jXVnrdXfxLQHsMq5GZwPwMFNVb+4KM9AuXbV5K/dgUk/jYm+AjqATcuLS
	 swA4ZHeewZ3DaOMAkgQw5JR2eJkzh4KoA7sMFKlDVY2rCnR6JePSkkcwvWXtVfHRFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ahhu27w01KlxzIK0GmHmgLzE9xvmQP51Q4Rg3P1UFJg=;
	b=vThkfFN23m7dlLXewUSuJdMgrTHIoyDa5qeIPm6BEicgyaLzibDk5pkbu3xiEhakyeuQ
	 bvHY4BjK8eT8Levuof5pZnv5h2g2YEcYt//Zu2knEN4g/BJkq0pys+4I1W2f0sLFOofS2
	 zXTDvGv6wPgnNmjTVC+z4YjJkhU3FW4zVq/lxCsYKinbqQAtk8UGH9ZYaBTskSuZs8NRz
	 mQ85A757TIhrAdrxALIYjii5de4bgLVCJMm8WMFbbFK0V/po1eRZVPZiyvcD64yE2W/5g
	 BhDzfzukCITilCUODaY7L5/yvOe4I5aA2LYjNXag+S/bQC1ZCdEagNtVKv49Fl1ce5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if+9lzn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6893E606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if+9lzn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B031F01563;
	Mon, 14 Dec 2026 15:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260925;
	bh=Ahhu27w01KlxzIK0GmHmgLzE9xvmQP51Q4Rg3P1UFJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=if+9lzn9HFZmVXR2gtq9EfJGnAfPkzjow1fdge4lmMvK/v8wDQrSa8g/0UyNtc0vf
	 fj/p/tuNqCpuE8YyCF+nG5/C1Ql1/U78buSPdf3k5NlIqpKUgpHkkk+urVSgT8iVEb
	 lurRNcj7SnyBC2lP/NGS0Tw0eLlshSWkRnScklcyQw6dCbAeOgJR5VcJuZ7fg/zpTl
	 98+jjUqUOg2NucsFEStz/ad+mj36ck9BN34GGUVeNr3/HKcWfslfxhKPBcngqeKeWK
	 SLH07t1mHnmQiaMJn7/xLi1zUelruQgBuv5EEJTRQMh9ejbNwgONygYwFZxO0ipkvB
	 rNfFN0HWiQ6lQ==
Message-ID: <sashiko-outbox-268812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:08:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: cache: redundant word binding in commit subject
--

commit b328f90b939ba7a194a279a132bf3baa38a94bb2
Author: Yin Li <yin.li@oss.qualcomm.com>

dt-bindings: cache: Add qcom,nord-l2-cache binding

This commit adds a Devicetree binding schema for the Qualcomm Nord L2 cache
extending cache-controller.yaml with reg, ranges, and an Arm MPAM MSC child
node.

> dt-bindings: cache: Add qcom,nord-l2-cache binding

[Severity: Low]
The dt-bindings: prefix already indicates this patch adds a binding, so the
trailing word "binding" in the subject is redundant.  Consider dropping it,
for example: dt-bindings: cache: Add qcom,nord-l2-cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D5
