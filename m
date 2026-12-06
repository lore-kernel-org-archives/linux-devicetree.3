Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576260;
	b=OhYDrx08FSUPTLH8LalcCTn7wtfDlrCWyJUWyGrfMAExz+bSTUiuZ8m7lWEGM+MpGqjw
	 kd8j2svgYeVlFrQZM3pbwNpR/I7ypHv9InM74kwOWaHpMgD4XpHB05TzgGF/N0YVNDmEh
	 Iz+3I1v2KsVCK22NT7Z1z/6IzokLfDh+0+R9J0JknBvYHGkKmti1o0In34fveIAuNYQfn
	 lZ3lVpL7KGjpQ8MawzcRfAypLNxevp6zPqNcZ9UO3i7A303NkbeFaezftwgoiqmYHu2Oq
	 k6aFtJA5iru7WmD4iyyTeGWy6qtwMYWBEfJLk6jPz2egl3BgeEgI+dhJO22n+YutC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
	b=fB3CA6d1s23WL7MjODyI1v2kjqufBpK4ELyWM1Wuw91dJSnePUdSpAH9TCoXLOGwA3EY
	 vURRDPSTYtYg29pFax0HDtM1jdIBgnl+KNh8ttuRlS9gIeAsEMFY2U8Sj0pIRjqt3pzHf
	 qfAGuWF9JUyeY15NRSNzaZ+97OHDWkRNN5280guF89x48yyej6BBuIm9xdOH5y+p3hqj3
	 iMm9ifJaagh4PZ9mMGGoSRmI43O+vYiCCBZEr2/AsXxJy47QcR+w6vdyq7Ik6UxpFBLQx
	 X+rP0N2QugWik5dc0E+mnfiAJ6BdDTqg6tZBLPzTa0kXIt6s6SQL85canJfVeWqWAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml3KEYYc;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B642B606A335
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B642B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml3KEYYc
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2391270f8f.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576258; x=1797181058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=Ml3KEYYc1vTojykTd2qy6bIeWoAOndMJd1VSBRspnkJfwvuzqe8q8vmp7+W7JQ3iGl
         mgroAFoG1bp+gcDc4yD1OM8x8MewxafVykxNwH4OFKT7QI0oznM8VATKUHzqvsZk9UqN
         HmUtCl6vL4hbzP67rkuCZFrBulQ7Hpe2hTTofW1YGix/gxlOfjF8dWNFibk/hgwNECJm
         lb/2AiQqXgKF07ppCB7wr1tOoKqupybQx3+CZs4FV6hfe3NrQmy2lhmybWXEOWDSEXld
         xIxSgHnegH+piuedFlkm7jPNiWFOQnqEIUmV6p3KJG4F0FOrD7QcY4H/xhtnyqqJuaVt
         Ihng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576258; x=1797181058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=NJ4WeFjFQt+8u/+BezA6q5E+d+0slLEAm6g1oozbXtTL6gmhS+bYdwcqecNBtTwVLU
         8Mq4Rmre9hEObgV3O7LOEWCjyhzkgkfFLFPYsJn6ElgLLM2TG4yIECbWza7hWvKEoC8w
         GOAkN+GMAKDrsEyDMb7WOT0olzNODiTKdBZpWC8zdYdHIXslweCoWD6HQXSShgl4MPsV
         htDxZiWTvh639mbWF2ylY9OGZU+pCx7Z3cVRbJ/+/kGiPBqd+WndOjpl5BDX4lxrLRM0
         uc44JRr9mXQRDAEXHiH1c3Fm8ZD8meKjF+sWs/XvA8eRsbicTWW7SY5iMiOt2z7a1Wt3
         VuGQ==
X-Forwarded-Encrypted: i=1; AL+hErHdYQjR5PgIdC4Md3EkSlsMg4mOevriml2XH3OGw3Gl/RrRALtEaTRnEPv4q3nVVSW0krPTLubTqGin@vger.kernel.org
X-Gm-Message-State: APuU4Z+mzyc7/DoyKVUDRZgqUjJ2bG03nVNuscu7NFsGHE/6PvDCVnPu
	jcwt8JuC2xBEZMo7cxsEx72MgxiV+TeH9sf0kRAxMseJIdojnczN8qXi
X-Gm-Gg: AZFdTZenkxokU6PhPYweSm7AWihw3NnuODQLw1Cb/UmmOAQw4zL4bZ+nx/iOD7i/5Is
	irO5l4DS1IbwQN+ofr4tl8CmHhMxRsBOZvgy68STigESvLeP5GgaMazu+srqADziRS/mXaTptx/
	v1PScuTXZxoHoSCg4ndCdV+aK5YEQ3GpIwQroYT8PEarjMC4+VqkzLtQBpYwn5S22V8QXnAYamA
	GJdaztLxheeYYorzcoqfGQdannhwR9Kg4yPdCCVNSWkQosrY2NIf2CG5lO1PfitX+hLjTxoaWmp
	D0WI2RJCxsR6pDED65+LmeeJvrymXNOiVbRhG6mCjl0dMraTi+7WVJdmwRDUrl9bMtzabwrtaP2
	BK0WDJSJXvjpGvRSN4XMBsK8GAUIFgC8iajxsBPXtj2hPHdDPWYkWubfSQXurZv6Ic/NWYKLH2R
	Dlqq2Lqlf3JQ+QiwtHiurRUke88qR42ACloFSkeMbfg32HrU8m7sT3n518dSFU+uFyW9eFayLFb
	sp3ogpyyWCfgGHAo97yR19y2Q35Ac9e+6htVJZDVoGUbZCkKAMEvnrLczeGWtcolJv4B1dxoNQw
	7Aoo4Eg4ED2pkVRPRMKnU/oGosVYPnh6juYTKEKG0mBkAMehcKJKQKNim+cp0Nhw/2P/fIdnrA=
	=
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr162961065e9.4.1796576258152;
        Sun, 06 Dec 2026 08:57:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17364a9sm89861635e9.1.2026.12.06.08.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Sun,  6 Dec 2026 17:57:30 +0100
Message-ID: <20261206165732.71111-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-5-wafgo01@gmail.com> <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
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

Hi Florian,

On 12/4/26 09:45, Florian Fainelli wrote:
> This is dependent upon the bcm47622 systemport variant being accepted,
> you can omit that for now and add it later when the binding is accepted.

Ok, I remove the sysport0 node in v2 and send it again together with
the board part when the binding is accepted.

Thanks,
Wadim
