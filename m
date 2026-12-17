Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534801;
	b=p5a/2cWSMKeDEWA/6m6sJJXNOPvdkdl1yrGb7+Iml1XzR+5rfuekudvDKyV51HYRKuVI
	 HNfBNvr4Mb0MKrSlXGlcVyDE4couez2LVlV1nkuzcLaa/5ACWdzlGXtE0msy7qaDV4z5Z
	 s7uFcSPVlDcQU/VxutzZD/2Boy2YuXDN3EnbqlpCDZtKmA+4wa7k3RDB/j1kF7BYBSToV
	 9+/wrCkP2Cq+LXOLkC33v7RX8qzck1TO9O4zcMnpbaN66yh4fc+/mpqVbtc/XZB+ZkkT2
	 OFFAYHbBrwD23Q66fjpTdr/Q/9mBVgXHHqJqdIrkFRdvkJ0IZknoHPkCN5XxORWjmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CtApyRj5Xw3BiHGSB2lor+Z6Jg9Q6eNuLEsrZDMrek4=;
	b=TTY40Br0eTgxRw/ZgBqrvotAChc0ZY3E6+XzMSPhE3DEyKTRVstEpFrj9ITK4POLrqux
	 3kGvB8mc7RlRHEhV6zzkk+H6wlfgbpF/DMCfOHVU1U/Vmf0smJXYFB3bWza9c+mdy2D7M
	 SH7rDQqXkNJMistfYfgvCJfcRqJ/lMatX8yJQ0DxzHdg2pyRv+FViIaqpT4Ej/9L4LXFJ
	 wqKrJDr59o2EEK7e8SP2DDfD3l8LFyQF0jbzwWtBqeT5Aypwjhhx0n7e9ZhYPTdi7hXxZ
	 /fKc9NAM1lDzDYvS9ndPawJrqPq/+o1XFYzH+5Sdoq/MjyK8o/TAlYJsfxRZ4FA9eJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0VzF9uO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2C8606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0VzF9uO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF77F1F000D9;
	Thu, 17 Dec 2026 19:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534801;
	bh=CtApyRj5Xw3BiHGSB2lor+Z6Jg9Q6eNuLEsrZDMrek4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a0VzF9uOh90onrY/Orv8g/PhgNDczOkAarjgKPwDLZlT0xiUyKNISiwtBHGRzInxJ
	 4WIVFYjEJ2+6COcmuzza8JP2upHCU8xCo5ClSD/5sGQJ2Ykg+KafRp0Yg0KYpb0Nut
	 LGNoP4UqL99CXJaccSkCiRuhRbbBjw07EQBCIBkU8haVuGDGVhhSKZ0v8+mR07EyZy
	 RXipb0aGGiwGemJsq7a7lxfXszJxqGqk2cAeH0AA72Uht0UdVkfIIFkpgrSaqIm1RO
	 NwCKUchWRnNDISbk3RyJqLY1mzYMjnLzaKbolYIkmqwbjjRAmrNI+MEDfw22nwQmPt
	 +OfKPr8E9Arqw==
Message-ID: <sashiko-outbox-276017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/36] media: qcom: av1e: Dump the VCPU and VCORE state
 on boot failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-13-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-13-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:13:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: qcom: av1e: data race and missing release-acquire on
  core->state
--

commit c2eeebccb536eb335d8977c519aa6527d701a66a
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Dump the VCPU and VCORE state on boot failure

This commit adds av1e_vpu_dump_status() to log VCPU debug registers and
VCORE status registers through the FIO window when INIT_VPU or
GET_VPU_INFO fails during VPU boot.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 39b8b2c3d216b..44c29ab439103 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -33,6 +33,7 @@ static int av1e_core_vpu_init(struct av1e_core *core, c=
onst struct firmware *fw)
>  	ret =3D av1e_vpu_init_vpu(core);
>  	if (ret) {
>  		dev_err(core->dev, "INIT_VPU failed %d\n", ret);
> +		av1e_vpu_dump_status(core);
>  		/* The VPU interrupts are already enabled */
>  		goto err_deinit_vpu;
>  	}
> @@ -40,6 +41,7 @@ static int av1e_core_vpu_init(struct av1e_core *core, c=
onst struct firmware *fw)
>  	ret =3D av1e_vpu_get_vpu_info(core);
>  	if (ret) {
>  		dev_err(core->dev, "GET_VPU_INFO failed %d\n", ret);
> +		av1e_vpu_dump_status(core);
>  		goto err_deinit_vpu;
>  	}

[Severity: Medium]
Does the lockless fast path on core->state in av1e_core_init() lack
release-acquire ordering and race with plain stores?

av1e_core_init() checks core->state with READ_ONCE() outside core->lock,
while the store that publishes AV1E_CORE_INIT under core->lock (and the
store clearing it to AV1E_CORE_DEINIT in av1e_core_deinit()) are plain
assignments:

drivers/media/platform/qcom/av1e/av1e_core.c:av1e_core_init() {
    ...
	if (READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT)
		return 0;
    ...
	core->state =3D AV1E_CORE_INIT;

	mutex_unlock(&core->lock);
    ...
}

On weakly ordered architectures such as arm64, a concurrent av1e_open()
caller can observe AV1E_CORE_INIT without acquire ordering with respect
to fields initialized under core->lock:

CPU0                            CPU1
av1e_open()
  av1e_core_init()
    mutex_lock(&core->lock)
    av1e_hfi_queues_allocate()
    av1e_core_hwl_start()
    core->state =3D AV1E_CORE_INIT
                                av1e_open()
                                  av1e_core_init()
                                    READ_ONCE(core->state)
                                      =3D=3D AV1E_CORE_INIT
                                    return 0
                                  read core->vpu_info / core->hfi
                                    <-- may see stale values
    mutex_unlock(&core->lock)

The plain stores to core->state also form a data race against the
concurrent READ_ONCE(core->state).

A later patch in this series, commit "media: qcom: av1e: Recover from
firmware exceptions", converts the plain stores to WRITE_ONCE() and
cmpxchg(), fixing the unmarked-write data race, but the missing
release-acquire ordering remains while concurrent callers in av1e_open()
and av1e_start_streaming() read core->caps and core->boot_id without
holding core->lock.

Publishing core->state with smp_store_release() and checking it with
smp_load_acquire() in the fast path would establish the needed
happens-before ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D12
