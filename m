Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869905;
	b=Mzjtigouj7ykNkHt4QxlmosxfS6YW1Ub+QVuKAHyp1NHlUruQ8iohuhzTZqVY07mTgGF
	 SWY5BnVThBgdWF7MJHveOTWyxlJz1kxd8SHtGgup2vP8C+9poLHj1N7E+REnNw/kbOtwn
	 cB9ufORnMUavB+yYOIq07qd4NnVWDsdhVltpTILGceKtMoasOjcECC/V9L7sRa0H61Ivi
	 CpW1CXaYY0dAT0f93avihrKre/p2fRihqSeUq/bsn4p/gmpIRPKONdDBU2vZaRy2ZVCYx
	 ohxeils6B4ghBsPGM1R95RPzfUCv9b2rmeJzwcw7n7tcUazlV63StcfdUH8bSQibd0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
	b=sRu/tNoNd/lM4DKb5phrHYGYaNXyIPnp52eauibrzIqRs/n64buVN7X8Tu+qC87i3+Nt
	 hl1tn3Srz1GUXPxfOseMfXLz4ISd4IVeqflFb157niPQvlqMAcAtr7bPc40KUq2nWyt+F
	 bHSceGu7aIAeUNLJyFPhdtyRt53FfstY75+nqbN39hpHiGzH4+O3CKQX3KcU1kP0DIgTQ
	 GdpnngUsLNBUeGqu5cF7AfmF+ITcqfAVwNvfnHyoxniO7EV7QlNIHM1O3Xdfjkl8EDdlL
	 hibyRmiq7j2UnMvS7am+qKBn6MFRW6ZJPp6kh8dpVA3oAQpjoAdsSKAyVa0f+3hbLeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvUN+lBy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628AD606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvUN+lBy
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so2452487eaf.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869904; cv=none;
        d=google.com; s=arc-20260327;
        b=kR5TABTf6SKtX9TQlnygzZ1bBknjwCluvwjwqOr8TLBguK++JXdrtRnREtqkMSFGW9
         QM6AAjtpwHwORRJCR9h/B7M9M3miY3R+KeUSENmlFDFVYA97WPlZzya5H75ODavDZdUp
         O+9gp6owiM4Kayfw6Ir95VGZrhoQKVo6oblTAB5yPOD2vLjNq4jxV6IoQheRQzpc0JQL
         1XGf5p/GzKM8qdQywh0qGc5qNW1rL3FYJZp1PFGad/7JVpxL9KeWiTqZ+8/fm5r+AYqW
         jRvwaahF4rJmmKHQTC/SW5PkLB+f72iqEEKywMx4lsR4J8K2k6c/5W1p//nq7DpzAKxF
         cIZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        fh=vzZEvH6hwuw6d0zNVEo49j6r2/D/ZLCLUYHOhN0gi7Q=;
        b=CkN4R7sErKUrPjyq1tsRYKgWWC8Nrho90UzKeXiAsPnX62Y6kB7IjNuUNi2zB4shq0
         sJNsnxZoCBSBdNq3e84dGXddAdmMrTO/mJ6OWnDWV918X1AVcGDKUSoAeGXI8W+pruO3
         KUpm/qJE5EUQ2Hgwu1BJh3ltI3ndUmIsIbkpG2DQs2cYuBBR9VafSK8Tn/tMYbIriW9b
         Lx7lHfS8l8cp7vrueYVijXpq7YQXJuskhuP4xf8aFcAm9aqox+CpmqB3t4A/qJU2vjKj
         l+FuxmqbDUc0zU8mLO/Z+FzjfV6rgzZhZzWSdtU50GgrKa6IhEFTi5gGq1/uJ7tlKYCN
         sjDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869904; x=1798474704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        b=SvUN+lBygDJ8YXQn2Pd9EOttCMYaDJ09q7Ohz8Nm0c+NImerNvnO5WDEC70ghsG5rW
         oQu6VBec7V2QKpMfJZT0kQsHUmaiOGZT7+bDXjgrbo4br/PlAYnLJnEpm54rsFxhNzN/
         loom1lLDuUNAgr0S6UB8zlh+iJEzlgmv3Tx0kJsz8L+3STbsSQ3FIKUlbl5s8yRUrHSg
         GsHvnpMuNJhm8bNMWSDfbelFwcGvykWP8BLtGX53g3Kg5MRA0sCc6DUyFq1ZYWK5Svse
         JatzlFbsQqTEAhH3ymjj0dC7WD5GrBytLnFoBGDPW/GsHJ5faYmT3+n1lXbd21MX8O3P
         G/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869904; x=1798474704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        b=ayUoOxvLiIuEPF6R3zwAbRlxdye0/ANqTgqvkVD9m9OjePmHSGlt5OhNHfbc+cBzX6
         hu+tOv+ch6G7Y32zcB47IeDVYnJ/WfM/w02Y6ZuL24EVcrFQpLcjXL5ErcLFi5MCjPX+
         RjWUFZDINKcaq/z2mU98fwipt6/q3y0TS/n6zKKRyCIL4/YFQFD1Sw6gqLY2J544M4YU
         UHYIn5YkmTf3IwXyUQkESKzQfc4J0e07Mlg1vegeNqqIoleCraAXWX6hHUs9Yb/c3vkr
         LGZTy7a7IyR1lZzViDp4UGERRL0SxxjjF8pDqk65pmgLIkT2D0UggNJy4txCmGZqjP0W
         vLOA==
X-Forwarded-Encrypted: i=1; AL+hErF9uezqvgrZUv82baCwKpcYGr9KsrEVaP0h+pdsz+3BFMlgFj8H8e2xzzYLm/38sNG1s8uyWCNa9lX4@vger.kernel.org
X-Gm-Message-State: AB4q+uGqOGpg/b/VDWcLVWYMA77ScUKbWYRo3DMKMK9q/7Q3neahSlVX
	j0QcVQP2NoXcTU71I2Aozw0iTRtdXQ5XztMMo5D+jGeBuInqbjeBkL+7rHFR0jok9OE3zdmvNJC
	u9J/3hPQqV6y4TLQlm182rFkEQOfwEmI=
X-Gm-Gg: AZFdTZdXbcp7l4RoLFJ+4iaoyCNCLyamONEQA5eo2RUWaVof1Zq1xmJJOvMTRFgNwOt
	3AxhFzVlRmY6zF+OrYthQzhX8pyltm5L1j5/ZFE41NeM3d8p1vjZjjc2WS9KnAo1AY0bNKABqIe
	6dkhh3dcSJ0ZcVXLgns24Gz6dZQ6i9QlN+8n1WwaLxTV0tFgVUyWfFTjnKTyLvLo2yqOR6IA5jN
	y1CMLO0tbTqvBSIrWiH6wFAu3TTGUcDTsgCujQuXIB3w44oXpW8hdB7ERf+0OdEkP5o9eq3rVwj
	xxBjoauFvy4b5cxomEOxCWm1hHUJf10koB9RsC2bhreEEzkYBv1E8WmHHPiS2x2/TnofVlPl9I5
	hjFeZdJadvPNPilZHS/57RhzsZSFa95Vqa759BtyerQ5+aTto3xGDyMpWEU4CMaDaZVTRoE95n+
	qjk9mlDydO5jGW7HCsKA==
X-Received: by 2002:a05:6820:1391:b0:71b:3f6d:6144 with SMTP id
 006d021491bc7-72ec79b0becmr5691407eaf.32.1797869904247; Mon, 21 Dec 2026
 08:18:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218170857.156953-1-paul.cercueil@bootlin.com> <20261218170857.156953-2-paul.cercueil@bootlin.com>
In-Reply-To: <20261218170857.156953-2-paul.cercueil@bootlin.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Mon, 21 Dec 2026 11:18:12 -0500
X-Gm-Features: Aa3M54pOKR2UDrzHdHo-4-luBBz_llhxI8gNm0DZWHpDs9tzR12tY_sV89P7IVY
Message-ID: <CABb+yY2_ivGQFXo_2tKgHVzPDfrE4Cjm0M1zmVrqO3UiQi8OnA@mail.gmail.com>
Subject: Re: [PATCH v12 2/2] mailbox: marvell-mhu: add Marvell MHU driver
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:09=E2=80=AFAM Paul Cercueil
<paul.cercueil@bootlin.com> wrote:
>
> From: George Cherian <gcherian@marvell.com>
>
> Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
> platforms. The module uses mailbox controller interface to provide
> communication between SCP and AP using SCMI protocol over a single
> shared memory communication channel.
>
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
>
Applied patches 1 and 2 of the 12, onto mailbox:for-next

Thanks
Jassi
