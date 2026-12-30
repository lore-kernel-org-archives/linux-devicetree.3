Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624435;
	b=vO9GZ0l84pn8KOnA5RWpjEJZN5y/R2YVMb3OzJAQmQ7oc/z/eXZF+W9i3sI4HBG6kEg8
	 hf/isb4JYwjOMjYkNHth9F0GECWkq3yzaxrmg5HJXdWOEhxZJbhNtRFAS6+JEt+6rnP5C
	 0TO6SSq6kJy4FfllndWEelNRbCvdi/hF9IriQuScQ+3SV/FCI+kFR4ZT151RIa17flXiR
	 YHmNW/Z2l1Z/9pwZofgKC/5Lu/V4tirkhFR6R3Vo93BYwDZ6vp8pu+T5VKJR5Ibenr4se
	 2gXWNNgCQWqSUHafALXUZXbDzumKyE1qn6SMu8ownKygGo/A+CYT+4ggMYQzF+w1RxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9iW4pmmCAPrilKIPLsujv2JVFiJ1jd0lYXq4SgAi35U=;
	b=H+J2Fws3j/Zeoee0+QepGu40Y5JKrcIRd2THZxmQdLNwZSJxOMeLs69kKx5iUkd/U9YZ
	 vG/2I+mQ/LNEf0LJjCeuFwUNkHGcWHHIpRgToBsYyXMKseZruA9rRQ1ceo49swlD6S28o
	 oBZ1sct4FxkcONW61JwSdSn5Jdg237Jv/avGMo5d04bBW6GuEsVNpERBDjYKFPxKUWDrI
	 6vvuvzfhMpoHLJiUsQZOkb0eKTduLepzaMp+3JMVhHxYw/ph8V0vpQRY6IJHBWOMPYZrf
	 OZQJcu9ci0N11kKi60+Pwf6SXFQ1tar9EB8MD9iSaL5UPCikXko1RiN0WpWyuUszFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZl7lJJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C6606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZl7lJJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186931F000DD;
	Wed, 30 Dec 2026 09:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624435;
	bh=9iW4pmmCAPrilKIPLsujv2JVFiJ1jd0lYXq4SgAi35U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NZl7lJJ0pLQS7c2hAVz5YLcxs0QwoOrWQhl7BqLePbgWXWOdhn8Sgq2i1WnWGaIwC
	 y/ay28uPelX9u/2yyL2i4x4lTB6jzlw0D98aiZWllSsHVHnYH2zKddITpfsIAyDtnI
	 hlWFIi0e33CQ7sX93of4Xou0Pc+MZ4Y4msLuLGa0I9SAgq4TP+NOsYeyOFgpYKwoV9
	 c3M4yRHNqby8MCLXqAMUb8qKlehblOreU+/K+vkZuHRPwF/6IjWDtLyLwaA4TxZMna
	 5+orBWntG5hUF4MfOfNoLGQlp2om6wVwdyCFnbgon8BjXC5jfw4akl8JEWHmZwqhMg
	 wHT0tPe7IdGpQ==
Message-ID: <sashiko-outbox-292646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] Bluetooth: hci_aml: move TCI operation parameters
 into device data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye He" <ye.he@amlogic.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-1-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
 <20261230-bt-aml-w165s1-full-v1-1-1d9da20034c4@amlogic.com>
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
Date: Wed, 30 Dec 2026 09:53:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Bluetooth: hci_aml: duplicated tci_data lookup chain across five
  helpers
--

commit 32136e55e12fe2ed716d64fd93b88d49219a1a49
Author: Ye He <ye.he@amlogic.com>

Bluetooth: hci_aml: move TCI operation parameters into device data

This commit moves hardcoded TCI register addresses and operation parameters
into a per-device struct aml_tci_data referenced from struct aml_device_dat=
a.

> diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
> index 13c3a5811768e..235913a14f643 100644
> --- a/drivers/bluetooth/hci_aml.c
> +++ b/drivers/bluetooth/hci_aml.c

[ ... ]

> @@ -169,18 +170,26 @@ static int aml_send_tci_cmd(struct hci_dev *hdev, u=
16 op_code, u32 op_addr,
>  static int aml_update_chip_baudrate(struct hci_dev *hdev, u32 baud)
>  {
>  	u32 value;
> +	struct hci_uart *hu =3D hci_get_drvdata(hdev);
> +	struct aml_serdev *amldev =3D serdev_device_get_drvdata(hu->serdev);
> +	const struct aml_device_data *data =3D amldev->aml_dev_data;
> +	const struct aml_tci_data *tci_data =3D data->tci_data;

[Severity: Low]
Can this four-line tci_data lookup chain be moved into a small helper (or
passed down from aml_setup()) instead of repeating it across
aml_update_chip_baudrate(), aml_start_chip(), aml_send_firmware_segment(),
aml_download_firmware(), and aml_config_rf()?

All five helpers are called only from aml_setup(), which already has amldev,
and aml_send_firmware_segment() runs this lookup on every 248-byte firmware
segment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bt-aml-w16=
5s1-full-v1-0-1d9da20034c4@amlogic.com?part=3D1
