Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332081;
	b=Egj5RiolmuKAx7XubgZae1DVWwpfLe6ryF5RIBVMbuSCg1116G2BOyR39M9iSjPWIamB
	 RrxF7qzsas+FLejqX6qpFxCrRus1B5t/W9a6yVTlAJaXCXykBL3lWcT7vSJ+QDf4aP7xN
	 zGIqCilg5G7zbHMxiSoe0TEjuSJL5OMAr6KIZ4Mm9DOesfjIV5jMi5VmEDJO6dFfkNOJ7
	 nGJXoT1N2r3jAljfZ2CTbBaHz9A/AsRD4FLhrIKmCBSk8283PEOmxRc4bPXQCciQ/XQnb
	 2EQJ9xg8ulP/ar7LK0zkSHD1Z3ycYEx+TTJGNjIJz5SMa93Q0UIF8W9N3DydMRtqzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=osgNsc4z8y1BnqK+K36i/+giCFCBXEfXU6N/qSbUe18=;
	b=4TH8c1HXQ9IvmDb7JM/JN6/y+CMgMhbBhzvul/eQjUyM8gyiGEtQcz/nUoCcjDQIoQEZ
	 PzKTJszXnRqOChtdL/cPdQjsXTqbfJeiMQk0wGCbzuT67ZZmciODPU1E7I1GIQNsmUloI
	 spaud5k8IVt0icyeXi6HSQkxpkITFRN+ZzPfv8FEeHZVl9Ul/WWl4ogNbfc/8GLMTgGlC
	 R6oxs83redWzs5mBMp+PKbKTPdlPWjhF5EFIhQz9uR7moIqdW6H5LCPGWprx7IqtUXzMa
	 Ivfu6PuXSkb5IDl228iF0M+j8y45RASvOU82IYLLg1g91et9cHEAsT7+bGL0IL/kTYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNZFigA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110F0606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNZFigA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E261F00936;
	Tue, 15 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332080;
	bh=osgNsc4z8y1BnqK+K36i/+giCFCBXEfXU6N/qSbUe18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QcNZFigADXHJEcn788I5qxL/MIymwcnFewbkc/IvKBo3Ua2MHM1S6pGSI1Q3zqJfK
	 pruEzgLhCTU5L73whxglAGKP+xG5jsMGqlNfl/Y5mJuq+EJ9qlIMQRjWWpOs2Y6zu7
	 d0fMot/kaVVQeazMiOsX6f7xoZ4X6KLVhJcTzwre+UP8n5jwr7oFzyIQ7jvtjGgeyR
	 UIGX4UHQVtpC9Z0e16ciFD2Xm/DTKjUXiQ+tjhMAIzHykOPcGcmf6Tw28SdppcFzts
	 wFTQy/C0wTiERufH2Krw2L5lhLe8X2i0Z+EU2k/wwU2RMUvuEBuqoTOP66fjrPKaWZ
	 JNzND8to04zbA==
Message-ID: <sashiko-outbox-270431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-5-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-5-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:54:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] accel/rocket: missing Fixes tag for 0810d5ad88a1 in commit
  message
- [Low] accel/rocket: commit subject line split across blank line
--

commit baed1575ca8c8f25013942682dcdf8ceefa6c410
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Reset the NPU before detaching
>
>  the IOMMU on timeout

[Severity: Low]
The subject line is split across a blank line, which truncates the title
in git log and leaves " the IOMMU on timeout" at the start of the commit
body.  Should these be joined onto a single subject line?

> On a job timeout the NPU AXI master can be left wedged with
> outstanding transactions. rocket_reset() detached the IOMMU group
> before resetting the hardware, so iommu_detach_group() ->
> __iommu_group_set_core_domain() asked the rk_iommu to stall and wait
> for the in-flight transactions to drain. They never did, the stall
> request timed out (-ETIMEDOUT) and the IOMMU core WARNed:
>
>   WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
>     iommu_detach_group
>     rocket_reset
>     rocket_job_timedout
>
> Assert the core reset first: it quiesces the AXI master so the
> following IOMMU detach completes cleanly. Move the detach after
> rocket_core_reset() and out of the job_lock (it does not touch
> in_flight_job).
>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
This fixes a timeout-reset bug introduced when rocket_reset() was added.
Should this include:

  Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D4
