Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425185;
	b=wAsfcU3YrVHvw4fCBFdc/mrzmAz8aQLz/GE9q2uXmutbacnMb/O+QP5FXcKZKG65PpN3
	 zWCZM9THC4W9NX970nLCx0Eaw/aK2EXXbVxlB7lceEKjP30e6Stvp80txyGt20Y3jhVsW
	 Kof1rARkPChc1lotF6WVxwvlaPkJ3O5zQkXOfTPGIcUHF4XpUoaF+TbvRjfeT7jhQvpb9
	 A0K9BOIigCB6omd8EyhcT/AptSbc0nPw9SYB9l2FF0SmJyNKyvXbqGUnK9RGLMHrf7gjz
	 V5v8RYDOMhtuGVAZy90jDqIp3OAV4k6+UQk3JXv5HyAj5w0ywLmo8WgX0oFDInc1fCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
	b=kZiLB0O7Iol0p32C2YA/p2n7FxVHAzCsq65kRFKA+g1mPz1Bpk+5L5n6kW9Wg9f08D2l
	 Jrm49tISn//MHQuZgp42jCCQIpWUdE8A3hxpnZSW4xX5RPAsDYAggv0hY4l1SOJ0R0+Z6
	 GLvFRT3TVvBn9ZstZlIGTl00/zdT1DsAZLD/wvsN7oypo4qU91KeF7rPSEF114IC/DZ1M
	 agQSe3k1vZMfiQpkvyh/HRnihb1OEUoPWfSZlBE2WwzwTap7F8xi5gfhHW9X0wj7bxrf5
	 9TEi5tkHngYgZOUfvbdkI51V2KUBTMgwghENadVTwOnvkZ99k3uplfM7PjpHQwUCy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3B5606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso12759021fa.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425183; x=1797029983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=cQG1rl9CEpvSN9lEdHMaR1xXyLPifUylqyTuu52nsIcsAB1l6Qr5bA2C6IooguDUD5
         uExrIPS5dUKJiTUxUOQHHPdX+m5awHhOSjQWiimpHfkljWo9p68B+KQsJtPIh5pHk9uB
         Yw0DEe/TxK9po68ac/tVqs2DPoqF/gS+rXw/AMSgIhCQwqtIs9jRkMZrPVKRw19z/kzl
         h4rUZDOkgnWmf91nEReMm10ONPG4yoTGFRe3aO5p0MaSl0Jh4GYPCDGY8xPSQhzpnGsj
         cvNc+llkenBB5o1PJYkLrXF5I85L5PLcqSkJvZiHsRdljVPligQPCn7LL9S75JlRI4if
         0Dng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425183; x=1797029983;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=LS/wlc0dCN0OrgJswMCU+aFEEI/VyO/r9VTFjF1EBvzJBYtYa0QwA06eerA2W9OdHW
         4SWxLnMcdC2gAgVfeXQPuRWVXBrKfAaZM2XJ6vdk44p6a+hr3fpw03vrszuQlHkhU2j8
         UdJnFIZLvpJ/7QXVC70HVXltI+DXz7z9M0XZFBf1DNOsoOb4UJqyjo7fNaAmHoL8CCU2
         wdDHmz9viCbawM6MuuDBB698azuQ/68dZOBUe6Y/pj3OmqDD+dFWHYE4iDtxVTPed4RG
         cnz7Nx+0o3AlKmD/C5/7zPRGPzevFEJZemKb8j6YrsEEaJNVp5IbXCiCn05nFqOXHv+7
         TpVQ==
X-Forwarded-Encrypted: i=1; AL+hErFFLsXESWTPVTlwF0uzTxalfQMW54k6Iu/OFb8a9kLXoci6CBL0mSFFpizURAykoFo++vHoN3s6/RKB@vger.kernel.org
X-Gm-Message-State: AB4q+uEgHgSm0Q6c2T8iHHmUZ41cGO5c+cLwVVzsXgujmUm22FcjQuhi
	AwNZR9bLiMj2FLpUKjuFPN1w04XHjblo9s9uqSyHAMXbQNnB6EmxKmDQ
X-Gm-Gg: AZFdTZd70XAAJOFy81nZFlSKwZMnqNk8VsBsHM6Htt5/8Lynm9Syl0VxRk5LVND82Fq
	QipZjH6FP8p/Q7Oe86cUOCVSnXQxQJVmU8U+++rPXJo6kkj/CU71k2+HwOukHhtVI+VDJ8giLzs
	RjDRuaS3mx9suRxT/IT2TgHWLRA3H/RqS30IrmuFyH8EiP3su+sa9N5lWi3hE8RIlSBqOXP5ogH
	XqqC9tnVW33IkQ+jACVWHndTeePpeRX424otuFo8HKrkrA4RnoieVbEHzkjKPT+lCmUPivDXBci
	vNjR5o/TjgB85ad4yCw8yU4NBOhJ5zIN+NkVcMtxXKdahX5tS5ERL64BsSM7HoW4N5YjJDdJkBd
	Pmaer8VQNsp0AQq/XUp8OC4fAPJU5rS60kbvNEO906IEUm66jMaNK4RF17WoQL7vWN/1A+I5Lwi
	e0tZGw4zLaVcuFU2lW68DzLD/lEhS1ZduogNR7s3+Qte1SsfZBoLOqmNWimAklnM3HZ9gITLhoe
	PGbFHR4eqHj0LOgVrljRIwAqJrJPIA99mdAD2p9vKefOAxvfRbzIS01l+dfjbo3AIsMttOWoKU2
	H0kUmmclatKyiS0IVQc3vDoTbw1mrwUI2uEf4DNLO7KyV752iu0yVIOqRDx8UVtne4Nw2PJwbNn
	MMNDoj3QFOGyrlm4V1c8YGOqSHkbdQV1oFaVi/iaH8zbFCmr/KnA9T/neiwo7V6DW/bCjiXTCyr
	1wlvHMIf15stOCh7kwPSzrOAkrv4w3n7g=
X-Received: by 2002:a05:6512:3a90:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c38622a1d4mr942981e87.53.1796425182740;
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] power: supply: qcom_smbx: report charger state changes
Date: Sat,  5 Dec 2026 00:59:25 +0200
Message-ID: <20261204225926.630082-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Oct 03, 2026 at 04:45:22PM -0300, Fabricio Akio wrote:
> Nothing notifies consumers when the charging state changes on its own,
> as when a charge completes, so they can keep a stale status.
>
> Request the chg-state-change interrupt when the device tree provides
> it, and notify consumers when it fires.

Tested on a Xiaomi Mi 9 SE (SDM712, PM660) with patches 1-3 on top of
the sdm670-mainline 7.3.7 tree and the phone's device tree, which is not
upstream yet. With the battery full on the charger, the interrupt fired
when the cable was pulled, and again about a second after it was plugged
back in, when the charger went from "Not charging" back to "Full". The
usb-plugin count moved separately.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
