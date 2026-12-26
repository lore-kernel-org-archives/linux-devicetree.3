Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269845;
	b=EQFNMz68xrgOPdRW295LNDVaypZCl9MD46sirMj/d6qH1nK15AKV3V4m2wG+iaYqmM8B
	 cArPhgWKWL6WaD0IY2N4d3g1s4QPafKMnJyrjHrax/6eX9oNllF2c5LcjAjyRG+UWxkLN
	 aXa/TU4VPucMup0tOiPkm7zobkgQ4Rg6NjluhbeaMYzY3Hjxxl3VnwRjAFB/u5n24iOse
	 vxDEE5kNATOE4H6zAUT1XPyPh4Y+60KwQXXKL09EZIoKDb7IW9Zs3Ec/hrC/ISjxA06JA
	 11dM9JG4s0kRH3V4b3kUAtM311DlULi0j5yT4z3nomgbjn0PjwX5ncUazHNVZ7f/rxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
	b=2Cpt358iWda4qM1Wv+rkQZCFF2VbNAlbkZkDhdwTNe+D3+nB5IN0J2dsH3peLkl66RkQ
	 KwN0g4VcorwRJsnP9TgKAqPBQyqfxhXTuJVR5HYbGM9fTqSFVvJUZdZX0EoEqtZ85W8Oz
	 h2LMlSRR42g/TcmjXGtT0mwAZ4mVVwa+woiiI3movKKs24fJI4hapfCw968AqtMAd24P7
	 IaAdUTPFpDjutJAQjOLNp9CxGFau7gYOcCsSjRcKZ9rhIf60AAA5zJImeIATHg71UPYVX
	 WRChPxX1z5scplRlgzjxz/suSui+6V2uHXEDcK2EYKffBHLgfBwJWaCgqcR366vMJTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2A3606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560a9616537so22684391cf.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:24:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269844; cv=none;
        d=google.com; s=arc-20260327;
        b=IpTHy0vPm5W/dLYaX7vfnSwQTV/bNB/o3Wty8G6A82wdGpXfEhza+lWLKrZ0RixYhs
         +jGbkTVVC1xQW7ELk2rO3/aJxRN7sdKxlY1ENExvzooTSCILNHPXyQPRP+09vErS2u4N
         KDGZi2MsKnYTCp+qdnIqtl0855NY+yUHt0zG5WExyojnHdoY6BKfxbh8+t7gar/IjkK/
         AIxRC8psf8p4kzzHfbqVs2XsX4NIaP3oqOXgtiDA4laJZIyvdcXBhOLOHQLjMqaVv7fu
         fGOZTuFZmRnKyy7qZYEXq4TO62CO1jEviYnjCpZzm7aKra5C2Eq4vgMgAJ4M+ws7+7Mp
         0Row==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        fh=MPddbemL0pg/hSMuvLJ4eUSAAq+MtaF1qfwXK458cC4=;
        b=oOGsENTZYx1RvU9DERFNvtw7WlSLQMDmWl0gkkTUzrwxx4Cy7/GdUki0WWJ63eAB1n
         OGP7M8lYAZbH+4za1O29TkJ7qbtIGht9JQjJKtUKaIogLnwJuzbGUKKI5V8aYD26p9hQ
         ThkTceuBK6EmrdTeTlg9rxM30N47tMrpoi2eXreznNfcX1nZLIiAvLiEAtULcFCUziOS
         P8KExJQlpUgMCiNePrkzvSNbI3/B16l/9ZzYTERzOg19dz8gjdUzue2EQmqz2figRcgm
         9OYplmNK26SVkKXERIiZblPWW8fiGNbflFJ/x8UixzYtJX7/uyWqkKOICh4lZGAISvwR
         deqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269844; x=1798874644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=JKDyIFedL5AaSuJRBUF2U0nsZ33x7z7cIsovvH5N4RcoxL/I13hha3gG1zqRCui3MH
         hJdRoHDVqUbyq/PHukiPrE9VEJucV/PHfTDs0jTed6mNxZHmdFF6sWkGvaAzInCuvBHL
         ZjsxnGKkENBSM0y1NqBFePCDlwjFCCe0vJ//TDyclh7Gx4D8jAvuBvRgOYmNdTVhlWut
         4Guow6VzJdQ3HCc9ggZbQfePSWKDHFw2/VtQaIDDFY1tm8wbjXloD7pWZxruFAp8sRJn
         AUqV/9iSe0zNUu6ZggUwIsfEooklICOvWB/dXMHwTQpz1BlIH0wLrcwe7tesU5sRKLRW
         zRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269844; x=1798874644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=Ib+U5JIdCUClopzBGaMU7vixyfW47AOnDIcKQy1fsUA5H9f6Uo6M9NhqG5jHGYkMNm
         fOoPMuu6oP+xd0/LBR33yIuS1CIFvfaHYAglm4CBi2cNPf7s+FpZ0gPOP/ZBhfazUdUL
         OQVijWltWpRDe6mf6DSuUBKzPobkzbqz6cDEpr2RlrKkFugogL+cbrjXIhmnf9lnQ4iV
         /eSP5aIcjWwb7GtLW377EzzoOQ3vQF5RUg7QcPIhSEdSFTd4RflBTw94uXqtGU/STz6q
         G02KnFJWcwUHmzgKf3GeVbe247M9DOUmMz5SMGhhno6HRGBummtQlBoY0TUWRXn9tdDR
         Jv4A==
X-Forwarded-Encrypted: i=1; AL+hErG5BYvOtbQNxD4kOZh0DXSIZB1oIfDrZegIHiOeItsZWeLYBJ0v7EM0eABq8NApLuojETLyimK8kjPm@vger.kernel.org
X-Gm-Message-State: AB4q+uHYk77tytqb/LTSztSf/JVo9n5/GEVoPnt1sUTo9IFCbbojewNr
	13jcf7DbJ5Z6Z6XwYXlG1qTGYh3Pz5ESs0og1cxR7tW29s+oWWSpgl09XuoAJjOskoHnCAvI97O
	szoKyAs1tiLHr5H/vi0uh4uaup7j1lpk=
X-Gm-Gg: AZFdTZd/t11x9sTs0tBsFbr6zgj1R3oF3/AUek3kaMCqLgj3D06HYdGCSeVbJ0JTJDi
	8g6xMS8eX0WW7D/YloI1DJKQ3YQiHhy58vza+4kp41W81JLDOldyKJbfjiR7dJvciezTfD6NTZ8
	w9/uonNUPB0jxVjhQP/UNmJyUCaKTrI8XL5B3httwJLBLOFir6vDDBGxWDt+zrQo7m6kHufsevt
	WQ3To1H0eB2rBrURuUCLeqphZKEwE42ZngUq/qLg5H+Tr/M9RnXsilfWC2YT3B5AuncL1jQ4d2d
	eoSXjvMKunRaWjXnJNFaDUzOiqxb46XHlhMKpC1sNCw6Q1f5LrYmBqsMGgxxDtWCUeCcYWkIMiW
	ULQ519JuIcag3SOk93kCSwdNBf9jlFYLflG56FyqBmj4CpFJ/g9Rml5Tlb4UKfVrp1BJ6pUl6jc
	R3
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr38075201cf.26.1798269844087; Fri, 25 Dec 2026
 23:24:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 16:23:53 +0900
X-Gm-Features: Aa3M54oW9PCAsfXm4RYWj24cH45WGm1VE0QuJ_3j0rD-dFTYghaP4ROH8XhQ_90
Message-ID: <CAKr_iV40R02jCjzfU8JNe9uozKd6c+tJ9EK2RZh3MBsmvhGH_g@mail.gmail.com>
Subject: Re: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Patch series [1] added support for the MT7629 TOPRGU reset controller,
> which made it incompatible with the mediatek,mt6589-wdt fallback
> compatible string.

The MT7629 TOPRGU reset lines are a superset of MT6589's.
I withdraw this series because it was due to my misunderstanding.
Sorry for the noise.

Best regards,
Akari
