Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483868;
	b=rgUjTtuhRKjyPwj0pKdeVZcJFYj03+H2pfGACfXgPLqREty/woCE05MRAAADhNlIT+XB
	 iHhevyMAAJphjFUecN/qzwtsBSPnQXdAVq1segU4/pQxav52nm25SY4qdhxYLERN/lyuZ
	 y8iwRIsO/g7kb17+z5SczOBrrgRtunOo4acKXqAPkno0ycJnNqGv50mHp+/WjdGEiJClR
	 hv1VoJ6ZBckGnCDwbG+fbJose7iILe36N5gu3V4K9HJ7w6Hl8GwRdMBYdSSdhwmL+ucUh
	 LZ2+mA4V3xRwqcM/WhfzHO64+WtVhRU/UuvIvHUuFwpc9ou+BEUI4uHQlkJds0b96kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483868;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=;
	b=OFXnZfsJWiAW/+rIDOGRqMHBl2I5pgjuHvIolpnzkDJGvPvqkt80BWOseeGnmM/VbYKp
	 Qe1Hnje+0kjGSARYlHiiGj7jF7hwDr6DmJS/gbroA0S618haGPX0dnioJxM7PMs8Ka8Iw
	 mwbfjBTOpqWFBJYBzBJf9WxFKXOBEr2ILzOckUD+UB1DjsQeVUFxEi6KbsQpsUYcSm4rO
	 wNEEeMWXsLCWBY6CFU6hzBylnBOXl2ig0ST5iFkYKYqE9XD3PE3XVJ++Z7HWp30c4H9vE
	 q4kdxspNm3es5woXze5f34AEezDWdEGf0cJ39SH6128438SK20j4vn/DfDBM3Ydni9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01771606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01771606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483866; v=1; x=1797088666;
 b=NaZZEOKP853R70/poryqEeBzRuhPSzmdFE/9aAxKtJPv0t5IZw7wXsIE+bkV/gh9P4OY39Lb
 RvtS/r4bEYLEqfrx2Qi1RAV0iVIIeb2mpO2fhowftSlvC1FJCgtIWPMjfBne9vIyjefV/K2UUvt
 mscYwAWUcxfnDfar8m1ApsAEyxjq51LuuYOGojkF+Ra12A+U7DFtUSaX51AKqvkuAqGt4sZgnv5
 nq3s8SIIzNf1DNcGHHuHFUmsA64MVhY5jmr3YWZW9T5MqPvi2/EoW0QiNNUy3/evoryIvTnsTEL
 14XvaY7Kujz0JvWGMXJ5wk3QTcZIrGrrGzG+/4kgGQC4A==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ea0d1a782be4478;
	Sat, 05 Dec 2026 15:17:46 +0000
X-Mizu-Trace-ID: 2ea0d1a782be4478
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 15:17:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: zinan@mieulab.com
Message-ID: <e798fca4f10331d4dacb80722925fa061fcd7202@mieulab.com>
TLS-Required: No
Subject: Re: [RFC PATCH 0/2] drm/meson: add HDMI support for GXLX2
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Kevin
 Hilman" <khilman@baylibre.com>, "Jerome Brunet" <jbrunet@baylibre.com>,
 "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
References: <20260718111527.119231-1-zinan@mieulab.com>
 <ac5ef957c03ab3bf3fdb464680f3b024a883aefa@mieulab.com>
 <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>

> Please rebase on https://lore.kernel.org/all/20261123-meson-drm-create-=
hdmitx-phy-v4-0-3fb94f5534ca@aliel.fr/ and adapt your patch.

Hi Neil,

Thanks for pointing me to Ronald's series. I rebased the GXLX2 HDMI
changes onto v6 and posted the revised RFC:
https://lists.infradead.org/pipermail/linux-amlogic/2026-December/031503.=
html

On the HG680-LC, I tested 2560x1440 at 74.97 Hz (304.250 MHz), which
exercises the GXLX2-specific PHY setting. Stereo HDMI audio also
worked at 2560x1440 at 59.95 Hz.

Thanks,
Zinan
