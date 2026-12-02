Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225025;
	b=Dk/LT7StTm9EqOwARVZYzLSV699JvBxFEsvC/dlkjoSvJNlZhggVtDeutRSV66vVwryz
	 CWKd6ZYSQdBxPvF3+I5faNb6UAxnaQwxy442mnLJ2bOONh3gYspszr7E1XJMG8qzTEx0V
	 m2x/YuVvWGT+wZawr9LvtA8J0mAk3TrKh28hdNRyPfMXqjWGRS74ia/t9+tl4u2riEXDg
	 hFEuJzWJtJbg1oJP4JMF7BPnKSzntoTHx+Aw9Js9ukUH5SJodpgoOL9dvExxfmamXr6g/
	 nsno+c4qEcyDZPB/y0BrkekPTWH159ufvMuFPwYOQpoCwnv+FNTi08mtcdIfwDtqmxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
	b=KqmPKwuk7RbxdmMxHgxyjxENS4QKxy9tax1KP91e0DrEBWwrkjsw1YE85gRD4u7JbU8H
	 PLah77dILA6uhYbRqx86MoI8ihCQrNbFOr96DAnslL3BZwJepFqVPe9ut8jTHtuFdvgDy
	 yy5e/whc8y7ch3aR2bGPZGdG3vlOGiQioM04sFu/59dLkNtU7NNAylJZZXP3Ya4TCWbGU
	 XhloZ3XyXXtGceQc/aAJ0b2OrawdJXccqQHz+UNuFhLjXJQyDA9Hmg+sP69L6jZ4ga77N
	 jsO72GFBnfOTuBmu8UIF8k5GZbVYPdUcmICDmsiu0lL9tbywCfJcbXJeXDOqX0tB8Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="XpFp/jaH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1373F606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1373F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XpFp/jaH
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d6981c67so90446777b3.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225024; cv=none;
        d=google.com; s=arc-20260327;
        b=TedbWYnnpM4MsUJLBUzcYLbsw/JDrBqnI6pAtL3hV2daqCcO3g0MCPEhuhQ6d5Qu+q
         Cb4P6IWa5A3vfX8iB0qeMzUEqmlesMfebF5Mhllhiv/HNK62BIXxIjlr1k+YenEfHKvc
         KFNvkNPpsCln1IMe8PNlrZzFlCcMtBMjpyxQK9lc6WA81UWClfrtkyq+k8akhOFKpwrs
         bwkbUZb2e3GaA5n9q37EG/1W/BR5NKFkGIUIMHZTHm2ddhMjGcmXDLDQaCGIOsdNU78V
         XwYLm5a54SNdCj+jWjfnowVmUoKRGoYoa9I1ZBBP1MFbHsXgQSv+ZK3VEhGoZW36wraj
         OEQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        fh=pt2vjZs3fS20sb5W9M92Q+SlLI6s+HsTJmtKrUn5HB8=;
        b=gslYlI5YOGo1xHNTY0oV4r3fm82x7WbYyqGH07//HLT8bqJHb0QG4BPS7TvOkIJjlC
         V5oadqVfIP1j115msaMFv3ljMf4Ey2sUTGCwIedvqgg/6PA1e4YMAADLJs44l/weDG+D
         90qhVklVi7D2KXxJSMeRFpINnHwpYjph2x11CQXC1EnUyoxN0qHJuedlvFZGQOddjjOa
         Dij61rkAdWqB9V+QolX+bR2TP3PEp1JQGNw7lXbfPLcueqajr0zbWdPpb6+ENTm0AUev
         o2cFuiE33IFe9gOUdvjX9cJL2L30q4ELW0UkHtEVrTMI4L2Qe98vCdYTSYaJFug1FaLv
         QXyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796225024; x=1796829824; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=XpFp/jaHxzl0IMbwcMupIpgk3g36vZJnJW/J5oTvcy2LsF1ManMVqnoskGSZinMD3S
         9kezzYCm0JJD6vPDaVbEvBZvoeDOqrK8nChPwNFKZ0V1A4j2LoFUdgeKXKKkgqFIaTE7
         m0h/thr332+iwmcf18WBhlw7Dv4JZ4vdTogVIDVCOW8MIUmKPKWxwzCHMNYAyn5gtcK4
         NutM7ZUCfXIpTg4C0/sVLG8wC3LTL7D+Lsfxn0uq5Q/HAGAQs1sEPwQrmSEWfO7jR0Zv
         f2AUTiO+Cfjg9jb2Oq/t9nTBT/j/fW26kkjsaiqFHY541yjxdCrew1vUCH48VTEpb3EW
         5fkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225024; x=1796829824;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=F0gG/Spi/W2p4bYCDv6cPNOJU7UGYwyk8grsMMwwjiWzkyKeK3M16naynKTlVDMpwW
         8N1Gd5VNa5jfhxqc+TDYWEDy0u3GUuZGaD69wlc4CW9bTpr1PutVFTGO74u9CdcF6Tvj
         I7/GBLUcd2Z9/Y2c94sEE4sFyvsShnulXmyV7z5DadZATDVVoyhnzSBAYhMZvfZfMeR7
         k2NU59KAWX4CKpX2vjfcybI2o1XKFnQEEfxxOQqQVRbqw1WI9+UizjgyqiU7ttWsM5RX
         ydr8HWcmpgTYtYwd9ZF8dGuBleHQ3CLp0z5yCeWzlkSll0xVf3HD8D9rUtIsTOgA3BEz
         X0gQ==
X-Forwarded-Encrypted: i=1; AL+hErGaosC2wI6WBkG9e+/XAjpT0lBtJxKDQYyHOg96uaf/Gn9uSi0Oz8jVyR33WcjXEVdLl71oCN1g9nFY@vger.kernel.org
X-Gm-Message-State: APuU4Z/E6LptyvfWSfaPueL9pQsJLvtEMaXFXACebo7bIV0Dj1VoJEgG
	P7ZNs/C2670RFUzwjA4N3gYx2+yc+zcu5yRLUqjMgo8fOqSDb86kf97AxCX4uEvWqagTtge0hqK
	CUYsBEnFVeL4z+CjO7q4NBhvZCiZU+Pc+rgCePISUOA==
X-Gm-Gg: AZFdTZfLn4HHmZX7Um3ijXsSPqYWPUCyYYIkSYWe98Qm86/HjbJVpHYtgH+fzRBADjE
	eyLQAoibGgs2wj53tabsUp/+Wnmrw80a6dq/vOqtOloRoa7c/GKkRijQolX1P+LqZV39Zx/gJb/
	MnQuZp4vYHr51iyBRpL9sv6XLxDdtZH/OYGhShdFzV6BQ9lEk2pfcawM7AWr3+lbl2ZMzm7vQnJ
	/UJpwCSbQDYwmyHX5x4qa4mjQ2yVUaIVykW5AFXA5qFwyT6qjXY5hrscK3LEjt+Wm6M7AuhlpBg
	5a87dhWfRTLitZoemobtDiumVesgIo6FDijbjFzcMVRVqoDXJHfCzCMj35yymFiOzB8KNYGgxRS
	RGyt32c1MP+t8ZQQDWEzcx18g7/EJiKNn+ujUOq+SNcFbk7C8o+aBXRhiUBnoltX2PL27Pdw=
X-Received: by 2002:a05:690c:6609:b0:8b0:eb93:fba1 with SMTP id
 00721157ae682-8b5204db372mr201202057b3.47.1796225023851; Wed, 02 Dec 2026
 07:23:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 2 Dec 2026 09:23:32 -0600
X-Gm-Features: Aa3M54pl5wmAzgOL2Aw901Ik0WhLj-AxywZvcpqu4ptluX4dlM58xzTdPNWHxRY
Message-ID: <CANLsYky+1ucU0yS5217hHD2Xiugjg4sc4jy=NdDsWM5fLVx73Q@mail.gmail.com>
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed firmware
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
Content-Type: text/plain; charset="UTF-8"

Thank you for resending that.  It is now in my queue and will get reviewed.

On Wed, 2 Dec 2026 at 08:48, Arnaud Pouliquen
<arnaud.pouliquen@foss.st.com> wrote:
>
> Main updates from version V22[1]:
> --------------------------------
>
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
>
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
>
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
>
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
>
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
>
> More details are available in each patch commit message.
>
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
>
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
>
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
>
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
>
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
>
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
>
> 1) Principle:
>
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
>
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
>
> 2) Format of the signed image:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
>
> 3) OP-TEE trusted application API:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
>
> 4) OP-TEE signature script
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
>
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
>
> 5) Impact on User space Application
>
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
>
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
>
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
>
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
>
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
>
> Best regards,
> --
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>
