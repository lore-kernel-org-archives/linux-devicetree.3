Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029949;
	b=03PkpIoa+71e0nqn/ta24bwkpk+esTjnirxMuOw8Cck7KZQKEJEFkIGcJM1lEuGoFkbZ
	 x78LiMs6K2TxFBL5+XHTRFGHGIUInKO1TUfXd9TrBdsmi+cVGsMPW1PtPLowFCekqxCgi
	 NQ3vZ8O+2D4Ui75/OhnicYapWZ4OD6Q+wNr5rp62PoSkxfk/QBX0Hga8J2yqw41LOhvcy
	 UXcjVrCWdNIAC5qiNg6LkUBQqaJuXEKibJg54kWy6xWcnsTo5l2Bptlwv9E+kAHnKGzd6
	 8DiDRNEEPghjECDzbmpL5UN3X/NEobbH0J2DHH0K0cn2DnIbH+Cn2/U+NByguLHB4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kS6+5UiTR+SFOSC/NhfRasRayNqKFtt2AU6uztWek5Q=;
	b=f+Cxipsp7x76LB6TME9oMl2NWcIjMhCzoXq4RcZdVWhxuIRq/EQNQhZjX0ym1nkLh5Bk
	 5NDiyTdhjjtqAwrC0QVyiyR5Yw92/31n4/8vkDkMcza4KpOijOrpnGbd6iSKAVtuYOYwX
	 oB7SUxFskF4islA9mBmXKzujz+LSJbZRlkv4SuHSn59kaW+CPRtlJ3hINCvlCTGl9/FZi
	 UpW63+J+lNArGqx5rdFcQmid2kP6KBcGibpYfLzv/WfKTMTFdHDzqJ/6DmjhMxx/u/Dyu
	 kqZjuG7Tfi6lLf9r3VSEq+zdgdkQBCtOOtfczD2v8w+e0uOlMoxPDuA5vDhjypPwIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT6QTn8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E4C606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT6QTn8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9B91F00898;
	Mon, 30 Nov 2026 09:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029949;
	bh=kS6+5UiTR+SFOSC/NhfRasRayNqKFtt2AU6uztWek5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CT6QTn8V8EzxanuAaBFKFTI89wwVelDRILzBmDfJ7XtbWrRtA/8+C3tLHk0PE+9xE
	 VYOs3vfLzvTzBngznT8baZmNm6SZUPhH4LWg22i7t7W6i9dFGxlL1At+NxOr5HtS7D
	 3x7mPtHFrbJ5umLQlt6uIETawl+1nRSvIJkDQvTi/Ua+wxVJFJaCfizkY20PLiR4PW
	 THW2Q86+aUKnffOLagzujfn+lPePwnmLOERWqtgsozNCR+eLJkZqNUU5ABATGuHw32
	 XkNsTOoDepJDo28ny4o6nq0bVMXxW58igOkOhNHIP+PaeaqZeHDYBHRJoN7g5TEgVE
	 Sqo/qKfYQoY2Q==
Message-ID: <sashiko-outbox-240751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: phy: add binding for T-Head TH1520
 USB PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261130-b4-th1520-usb-phy-v5-1-230a05b7e5bf@iscas.ac.cn>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
 <20261130-b4-th1520-usb-phy-v5-1-230a05b7e5bf@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:12:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: redundant word binding in commit subject
--

commit 60541aefc91c50a6e2a1d9b7ba0df4ac95d31054
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

dt-bindings: phy: add binding for T-Head TH1520 USB PHY

This commit adds the Device Tree binding schema for the Synopsys USB 3.0
FemtoPHY and glue logic found on the T-Head TH1520 SoC.

> dt-bindings: phy: add binding for T-Head TH1520 USB PHY

[Severity: Low]
This isn't a bug, but the dt-bindings: prefix already indicates that the
patch adds a binding, so repeating "binding for" in the subject is
redundant.  Following DT binding conventions, the subject can be:

  dt-bindings: phy: add T-Head TH1520 USB PHY

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-b4-th1520-=
usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn?part=3D1
