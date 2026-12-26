Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251561;
	b=fQmBubFbibQV/42jF/6Lui0rRW4++WkIUZ8JbiGsxOpHGmtKiJBbYtm+wLobnCcA35QP
	 kpYvHXWvcXd2rc81MuiVIw64VU80uo9xwLDiHiCUD/5TmZ6GrizyOhajDAVsCmjJNObhz
	 tw0oumhVxo1uSlWdiMPWcURiHfTgP2wiI3ztBYMzZlgJOh54tjMDPxX6QWU6vHnBuOrpy
	 lQivoLFmPAvtTGlSo7IZ5sEZwmhbPnC+MdyQhZ0Rt1/TEP8pI/lJ4rScRjyGhjCBoDWLf
	 fCRHc2OyTMpa6vgIB9GVYumPUXrIwTZZF0rSggv6OXSI1tNVY8k7QaRw1aOCoeCaZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=l6Be6PUGxAE2uVKzea6tApvttrwDkJY69CfVUoK99kzY7QeurxvzEuEK4+cshsg66iyQ
	 SFGsMfZ0zuueCXYkLiC4Ji6KBvoHWUfVrcjJiKPJC4nEKsL9lHz3kux1rQn/isiHT8Bm5
	 gDxR05vWNKG4UjY9ygPZmK0/x6D27J3DzPETPqll1qiBMXnQ5rY2bM2w6MIoiZ+WXjQpc
	 KhsGuv316hPdTUMk+/XhswZAVdAvWRW+vRzSEQaK1/i6BMHIVl3aE6C0U7uziW5rCY8He
	 /TtD9uL9YGSNgpLO9rhqaXytv7Aq13jidEz5kPO12HI7rVlMS8sVOAd4ZBlB7pTPClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E6D606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E6D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itx4r1k6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so5083380eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251560; x=1798856360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=Itx4r1k6ZPb5G7SuaIdFYoRfn3rkqLOZfFeCST+5pk2wtgy2puE6b11Z1mZcuwWwTg
         SxmZI+31ZSST7qFEGcX0hE1OnLrIUb4fMRe3j/JWxUq8yT/yQXGjdFfOi+vm6y5FJ4lV
         yTUz2c8tZ3KPDDe/d+gy2RaklnADSUUB5v+g4U5yJH4d0cNDuIKFm378lX3J8WyZ9gSJ
         +gOPNkJUDnrqcB+C/nDyOlzoNHqifccXywkMkXPwDtH3YwTn4AwNrn3j0dm33cRMNYNE
         1J34PkrznkLecGiExuTiK+TlDiRmro0dUTAJ2H2G3nuyUB0sgh60OfIJSYPwzm0CGpra
         aOeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251560; x=1798856360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=CZyn+cRE6Vpzl9haqdICNNe0CyXgRBowln7hKDF+cCD22mbJXS0K1GhB+WG6Es+hRS
         mOuyVJmgvgOkykrPHvZv39The0nZmm1oxA6rfnzvClxHpPB5ofUd0GxB+w48usRI72c8
         6SpB6ZMIwW0YZsqMQtEOg392Qo/QatXolBjyD+EluTR9PSH16BYBvUnnDDIttOaCvwmo
         3mPWWm3Voav90u8BfdAEWR3VHl6tYe2s75/KH1GU+eOHTzuVMdlcAjjwE3wNzfEyYigy
         sQWXkLS+GAx5y9mBCe5nRl+qOMgQ/+vx/gtDsgYiK4KwkRNgKdJzRGevPxLZ+RP/MC3T
         MyDg==
X-Forwarded-Encrypted: i=1; AL+hErGtPOeG5IH2bA1kGB4VggL24EYlRZv7TEs6ojsikH/0eXHiHr5Za94id2NHy8g6qd8t/OiI+pigA82n@vger.kernel.org
X-Gm-Message-State: AB4q+uELJ0PjluN6j+ThTf4efYbTsXI9cZKfuWEV4P4rz5U2Ze4HuunY
	IVw2zewGCyd6hvPRgl+Zqlx0oqg7hNYVUtgl1sr58Iq3rtzSWKeHAnyz
X-Gm-Gg: AZFdTZfgvHArsQ5SH+E80zFdd8C4elUYjheQ0mgVwXSxAqjSIK7faaqZ9MicbngrhWZ
	AROr86n5kEOd/KB0gu2V6WJ91tH09mwsEE2cEM3J7AHlwEOGKR6oK3fO7sOGVCYg0VwxDvQQx0I
	k0OpFSzlng3S2CiaBmSeJMPhRAxb3ZcrxgFUxDKxZ6Bv/luqtChwxeAxXnIkZKlDQwoKr7YX/hx
	qt9ZO0UJ9sIiJy6UnFT56lfxxXQTibDy1lJh6yErhh88vE2xNolNUFD7tILrKHwSnPsiNl0vzsL
	YorpzNaK906zBiTKcBH4WNknv601zbMTvgOde8gmT79nG/hoKf4jp6swYMzwb4XKFP5S4mAMeJS
	Fn/spAslVweAtIqvYsisL0bP1nnYfyVV6EaRgkHVUMXVMI4yrq03ZBDR+ZzEKpu8YwxgRidWQBu
	1rhyCmZHFRBi/8DJyLEdVDyWzGiL0k0S8wo+ER7TEoNa+Cr9oDvIszThZMIhGIey72ENfJKbB1C
	4FoqpTAZU6ma+ImZIDNq7d3drPWzmMhxJLJIL5ClIjupNDsQiOUIq2a7FVKe967EXLfiCnDzgaw
	6Xa/SyuvuptwDWnxlQQdOL4TbtbAUaGvUNMSCR7z4NhoYmPEbhX4ZJbvwOhhLWSt1KAQ+wohM7l
	uAc9zQT+690OPR4nHA7pnDCKuxCWwVKPpUabcUQ==
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr18403955eec.8.1798251559785;
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm41989238eec.3.2026.12.25.18.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:19 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8kIMl9-4grVrQ_@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
