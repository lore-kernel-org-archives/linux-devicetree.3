Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528875;
	b=V/8ebeYZf6NRXyNfktkKwRh/G6IlZU913n6N0d2pSrrkkKE3OK1TJBDBqfgd9v8BpIzN
	 XUvyBZ9lo5zfI5c4mnAY7dZTptH3bS9Rq4GAMALjeujhGMDfqVC2FARFEDrqxVwkKfy4W
	 d6JZhh6iylcKPDdQg5ZbXJj88QKhXm5hwNo5/u42f2k4MHrAH8dsWNe3zKQ5fOIIn3swo
	 y3fS43DwLdfb6JDxAqQG0doa91ZDFR+OatRsNgYTK1NtfApF7XpJnwRrFuIHgSba9gf8y
	 66i17YS72WRUxb1141mQIexbglSU2Q12IRwtAh5YzhZ8TXqDVCk55mfJQWlYe6ow4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C6fjpw82CVoYHIZrxJKgNdB3j8QfBS/0vkYzQGwNlXk=;
	b=esMJTgcFtdNPWFbobXPZgwx4M5G1dQAizPdKYOS40m/A4sVP5ByFxvQfUXVhwdPiTumz
	 BKaNFejCavda7gnmgUQ3QYdZW1BeIQHuc0WSXipj9OEH7NA7Qu+2Qi4mNfYp43bLTze2f
	 TxzOyoPcrJiEoYR8L93a9DQJ0LMAYkn0qTYlD/EiLatr5Hgz5hDBd1AYxj2875U0/IYHi
	 o10CFZKPXNVNYUSfQTzyZOzqpuFO3h1G1jEXbh/+OMRYoEGL8uwNguG16nmJm74AIW4D1
	 4/jtQTw0Vjq6WdWpGQRwoWUsap6QIdd7UeXHS9FsyxZgj//ZQrGAFb5Rpevp/elNzWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7mmdYPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BB2606A31F;
	Tue, 29 Dec 2026 07:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7mmdYPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CABC1F000D9;
	Tue, 29 Dec 2026 07:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528875;
	bh=C6fjpw82CVoYHIZrxJKgNdB3j8QfBS/0vkYzQGwNlXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7mmdYPT30IRZoMLksXoBt7Cb9xPcjWVEVB6N0omv50yr8lMioo5DmC8ERTLHlzxs
	 j+ANq8xsOQpZuaEZ7IuDS/6rP6gsmBEs4vZJfQrY89Aivez/UCGPjrvFyf46yc65F3
	 LZr6vg3UKBJhXCQENQnNvtUNP5llr1INk/Wo4q1a8kYkH6+yXoJsuWGeV8GQCohI6l
	 l7lFsWpYP1DfX2jigb3xRKjhRbywY68Ab2FTN7q5vhaHxtf1UJzmgWpd7Gbe4PKHog
	 IxHKiRgRh5dSreIQw1mMwqWFu9gGTu0DIq7ynCgAfhFzWP2H/z+1sVJfIBio5vlydl
	 ibi6y0nTIDCWQ==
Message-ID: <sashiko-outbox-291244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 5/6] firmware: qcom_scm: Add secure logging SCM
 interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-5-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
 <20261229-qcom_secure_log_rfc-v2-5-e04302779d2d@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 07:21:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] firmware: qcom_scm: qcom_scm_register_qsee_log_buf() narrows
  u64 status to int
- [Medium] firmware: qcom_scm: QSEELOG helpers misroute under
  SMC_CONVENTION_LEGACY
- [Low] firmware: qcom_scm: qcom_scm_get_feat_version() doc contradicts
  code
- [Low] firmware: qcom_scm: qcom_scm_register_qsee_log_buf() doc
  contradicts code
- [Low] firmware: qcom_scm: qcom_scm_get_feat_version() duplicates
  qseecom version call
- [Low] firmware: qcom_scm: QSEELOG macros placed in SIP section of
  qcom_scm.h
--

commit d9dc0ab40522cc6d06c6ed8cb3c3ad3c531b76e8
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

firmware: qcom_scm: Add secure logging SCM interfaces

This commit adds SCM helper functions to query secure firmware feature
versions, check secure log encryption and access policy, and register an
HLOS-owned QSEE log buffer.

> diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qco=
m_scm.c
> index ee2d801892b0c..242dce5775dc0 100644
> --- a/drivers/firmware/qcom/qcom_scm.c
> +++ b/drivers/firmware/qcom/qcom_scm.c
> @@ -410,6 +410,38 @@ static bool __qcom_scm_is_call_available(struct devi=
ce *dev, u32 svc_id,
>  	return ret ? false : !!res.result[0];
>  }
> =20
> +/**
> + * qcom_scm_get_feat_version() - Query a secure firmware feature version
> + * @feature_id: Firmware feature identifier
> + * @version: Destination for the firmware's encoded feature version
> + *
> + * The returned value is feature data, not a firmware status code. Its
> + * interpretation depends on the feature being queried. The destination
> + * is updated only when the SCM call succeeds.
> + *
> + * Return: 0 on success, -EINVAL for a NULL destination, -ENODEV if SCM
> + * is not initialized, or a negative error from the SCM call.
> + */
> +int qcom_scm_get_feat_version(u32 feature_id, u64 *version)
> +{
> +	struct qcom_scm_desc desc =3D {
> +		.svc =3D QCOM_SCM_SVC_INFO,
> +		.cmd =3D QCOM_SCM_INFO_GET_FEAT_VERSION_CMD,
> +		.owner =3D ARM_SMCCC_OWNER_SIP,
> +		.arginfo =3D QCOM_SCM_ARGS(1, QCOM_SCM_VAL),
> +		.args[0] =3D feature_id,
> +	};
> +	struct qcom_scm_res res =3D {};
> +	int ret;
> +
> +	ret =3D qcom_scm_call(__scm->dev, &desc, &res);
> +	if (!ret)
> +		*version =3D res.result[0];
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(qcom_scm_get_feat_version);

[Severity: Low]
Does the kernel-doc for qcom_scm_get_feat_version() match its implementatio=
n?

The Return comment promises -EINVAL for a NULL version pointer and -ENODEV
when SCM is not initialized, but the function dereferences __scm->dev witho=
ut
checking qcom_scm_is_available() and writes *version directly.  Future
callers relying on the documented contract could omit those checks.  Either
add the checks or update the kernel-doc to match the caller-precondition
convention used by other qcom_scm helpers.

[Severity: Low]
Can qcom_scm_qseecom_get_version() in this same file reuse
qcom_scm_get_feat_version()?

qcom_scm_qseecom_get_version() already issues the exact same SIP svc=3D0x06
cmd=3D0x03 feature-version SCM call using private duplicate enums
(QSEECOM_TZ_OWNER_SIP, QSEECOM_TZ_SVC_INFO, QSEECOM_TZ_CMD_INFO_VERSION).
Reusing qcom_scm_get_feat_version() avoids maintaining two parallel copies =
of
the same interface.

[ ... ]

> @@ -1128,6 +1160,83 @@ bool qcom_scm_restore_sec_cfg_available(void)
>  }
>  EXPORT_SYMBOL_GPL(qcom_scm_restore_sec_cfg_available);
> =20
> +/**
> + * qcom_scm_query_encrypted_log_feature() - Query secure log encryption =
state
> + * @enabled: Destination for the firmware's log encryption state
> + *
> + * This legacy query does not report plaintext availability or QSEE buff=
er
> + * access requirements. A zero result does not establish HLOS log access.
> + *
> + * Return: 0 on success or a negative errno. The output is unchanged on =
error.
> + */
> +int qcom_scm_query_encrypted_log_feature(u64 *enabled)
> +{
> +	struct qcom_scm_desc desc =3D {
> +		.svc =3D QCOM_SCM_SVC_QSEELOG,
> +		.cmd =3D QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID,
> +		.owner =3D ARM_SMCCC_OWNER_TRUSTED_OS,
> +	};
> +	struct qcom_scm_res res =3D {};
> +	int ret;
> +
> +	ret =3D qcom_scm_call(__scm->dev, &desc, &res);
> +	if (!ret)
> +		*enabled =3D res.result[0];
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(qcom_scm_query_encrypted_log_feature);

[Severity: Medium]
Can qcom_scm_query_encrypted_log_feature(),
qcom_scm_query_secure_log_status(), and qcom_scm_register_qsee_log_buf()
misroute calls under SMC_CONVENTION_LEGACY?

All three helpers pass .owner =3D ARM_SMCCC_OWNER_TRUSTED_OS and
.svc =3D QCOM_SCM_SVC_QSEELOG (0x01) to qcom_scm_call().  In
drivers/firmware/qcom/qcom_scm-legacy.c, scm_legacy_call() ignores
desc->owner and encodes only SCM_LEGACY_FNID(desc->svc, desc->cmd).  Because
QCOM_SCM_SVC_QSEELOG shares service ID 0x01 with QCOM_SCM_SVC_BOOT, calling
any of these helpers on a legacy-convention platform silently sends commands
0x0b, 0x0f, or 0x06 to the boot service instead of returning -EOPNOTSUPP.
Rejecting SMC_CONVENTION_LEGACY (or non-SIP owners in scm_legacy_call())
would prevent this aliasing.

[ ... ]

> +/**
> + * qcom_scm_register_qsee_log_buf() - Register an HLOS-owned QSEE log bu=
ffer
> + * @buf: Physical address of the buffer
> + * @len: Buffer size in bytes
> + *
> + * Return: 0 on success, a negative errno on call or validation failure,=
 or
> + * a nonzero firmware status if registration is rejected.
> + */
> +int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len)
> +{
> +	struct qcom_scm_desc desc =3D {
> +		.svc =3D QCOM_SCM_SVC_QSEELOG,
> +		.cmd =3D QCOM_SCM_QSEELOG_REGISTER,
> +		.owner =3D ARM_SMCCC_OWNER_TRUSTED_OS,
> +		.args[0] =3D buf,
> +		.args[1] =3D len,
> +		.arginfo =3D QCOM_SCM_ARGS(2, QCOM_SCM_RW, QCOM_SCM_VAL),
> +	};
> +	struct qcom_scm_res res =3D {};
> +	int ret;
> +
> +	ret =3D qcom_scm_call(__scm->dev, &desc, &res);
> +	return ret ?: (int)res.result[0];
> +}
> +EXPORT_SYMBOL_GPL(qcom_scm_register_qsee_log_buf);

[Severity: Low]
Does the kernel-doc for qcom_scm_register_qsee_log_buf() promise validation
that the function does not perform?

The Return comment states it returns a negative errno on validation failure,
but buf, len, and qcom_scm_is_available() are not checked before
dereferencing __scm->dev and calling qcom_scm_call().  Either add the
intended checks or update the comment.

[Severity: Medium]
Can casting res.result[0] to int silently hide firmware rejections or colli=
de
with Linux errnos?

res.result[0] is a 64-bit u64, so any nonzero firmware rejection status with
zero lower 32 bits truncates to 0 and looks like success to callers.  In
addition, QSEE OS returns failure codes such as QSEECOM_RESULT_FAILURE
(0xFFFFFFFF), which (int)res.result[0] turns into -1 (-EPERM), colliding wi=
th
negative errnos from qcom_scm_call(), while positive nonzero statuses would
be missed by callers checking ret < 0.  Checking the full 64-bit
res.result[0] against zero and mapping rejections to a standard negative
errno (or returning the raw u64 via an output parameter) avoids both issues.

> diff --git a/drivers/firmware/qcom/qcom_scm.h b/drivers/firmware/qcom/qco=
m_scm.h
> index 06d750814d091..ce77abd5e2819 100644
> --- a/drivers/firmware/qcom/qcom_scm.h
> +++ b/drivers/firmware/qcom/qcom_scm.h
> @@ -114,8 +114,14 @@ int qcom_scm_shm_bridge_enable(struct device *scm_de=
v);
>  #define QCOM_SCM_IO_READ		0x01
>  #define QCOM_SCM_IO_WRITE		0x02
> =20
> +#define QCOM_SCM_SVC_QSEELOG		0x01
> +#define QCOM_SCM_QSEELOG_REGISTER		0x06
> +#define QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID	0x0b
> +#define QCOM_SCM_QUERY_SECURE_LOG_STATUS	0x0f
> +
>  #define QCOM_SCM_SVC_INFO		0x06
>  #define QCOM_SCM_INFO_IS_CALL_AVAIL	0x01
> +#define QCOM_SCM_INFO_GET_FEAT_VERSION_CMD	0x03

[Severity: Low]
Should QCOM_SCM_SVC_QSEELOG and its commands be moved to the
ARM_SMCCC_OWNER_TRUSTED_OS section of qcom_scm.h?

Placing this 0x01 service ID between QCOM_SCM_SVC_IO (0x05) and
QCOM_SCM_SVC_INFO (0x06) breaks the ascending numeric order of the SIP
section, collides visually with QCOM_SCM_SVC_BOOT (0x01), and separates it
from the existing ARM_SMCCC_OWNER_TRUSTED_OS calls block below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom_secur=
e_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com?part=3D5
