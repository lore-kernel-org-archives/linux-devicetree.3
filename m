Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480194;
	b=JDAgznT+zb2b0l8fECLI3nL1qGk79bxuFq8M+xrg7rHQGw+xKjxE1mKF4QvTS3D6rMRI
	 sYgRRdlNooUILQgw25rGw+5MwpuLYqugtkjSrKSagS9vguoH2lpPHH1jDpDMZKeTLHki1
	 55JLY/WJequfU4EqqWA8O4d+jRw0rTkHoofmSPdBUV2Ic+P9RS8Gy9z3i6EE0xN7IO3O8
	 WkynndOd+Ru9da0fRO8lP+eofM6gv8m5hENo1sABO2WcmT9se4q4nbqMU3K54N/4mYSso
	 ZAWOC39e4hAPttnHBw+7RP/OqI+Gao9p23sW14qI1b3xOErej0RRxohV9s4nUokSjpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+3I6Ja4xCHEBWlg1BiiqT3x8pYLJuWNARMHhx6vHD8c=;
	b=JT3D2CadYgu4c6Pc8RA/Ea2yf7UziwFYF2Y3yucajer6JOEKYnJ105jxZZFuyW7hGZRM
	 dvtukJ0BJ0YrWUTpTqlBpVhFjLPB9397sVnBKq56KHHIMMIfTXzPzHOhXjhllH3anidM7
	 +X/6a/JYJAcF+7hPuC0YQcHSnc5k3j1riPImtWi32k7e2OOvefrwIugGbupDHl5rUKKHR
	 6DJzq1pz81rYb1WVpuurS/EUhdEZfR8QWWOns3CidGhMlJJGpBq3i7AVf+SV8TFGqJc/o
	 bY0vgo8O5TTpGTKs3A/LROWcrB15git2Q1YYJUI2K9UxfwkkI7eMO7hiyHrhpRudsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQlu52fP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3715606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQlu52fP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328FE1F000DC;
	Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480193;
	bh=+3I6Ja4xCHEBWlg1BiiqT3x8pYLJuWNARMHhx6vHD8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQlu52fPZ4A2c0qNV+JbjPbLtl6Tcy1PYMLxCbQBk6zndjoqrxF79jE0oP4NyECXf
	 Zi1BCgzNL2dJgkwX2XCkInCdsTuS9VsqT4Ul6iXN+M/ZEJNBu1697+bSOXq1xusKDL
	 087xk8hnlR5cENzz59tKi+eGOdu349c6YX87yxS9fb8lSnzGWq5o4h21P5IPnYpaxG
	 mcvOfAHdsPQAsxxBb1VxuOy790z0lHPuQXSPtGpHvp3Gliqh671TCSocfZTMdBEM6h
	 BsfKZ8vCUlZyBkexSTvM7hHviMwTjRxedemLxH4wpNMpC/+8w0puKVSoCoUSaWYV9/
	 mvqHRb05RipCQ==
Message-ID: <sashiko-outbox-290692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/11] drm/meson: dw-hdmi: Use the generic PHY
 framework for the HDMI TX PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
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
Date: Mon, 28 Dec 2026 17:49:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: commit message claims named hdmi PHY lookup instead
  of unnamed
--

commit 8d0872825b4c2dc2c09e2d60e1a2a6142ddcd5b4
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: dw-hdmi: Use the generic PHY framework for the HDMI TX PHY

This commit converts meson_dw_hdmi to use the generic PHY framework for the
HDMI TX PHY, with a legacy fallback when the device tree omits "phys", and
adjusts suspend/resume ordering for the PHY lifecycle.

> The "hdmi" PHY is looked up through the "phys" property of the HDMI TX
> node.

[Severity: Low]
Is the "hdmi" wording here accurate?  Quoting "hdmi" suggests a named
phy-names lookup, whereas meson_dw_hdmi_bind() passes NULL to
devm_phy_optional_get() and the DT binding defines a single unnamed
phys entry with no phy-names property.

Dropping the quotes around hdmi, or clarifying that an unnamed PHY is
looked up via phys, would match the code and binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D8
