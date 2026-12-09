Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820627;
	b=Br+4/m7VC79F5qugMDf3ake876dQnsFkB53dbIup03uIhpEfUa0ZXCgeCROBXpyhlAQI
	 hrS2zkb6RN3E2HsrhWyvnKM+8FXJRizbsiuBZxXGcu4VmXC730eRDV6edlbTS7A21mi0o
	 CgOMZDXBtnGTI1mBm3a+fmchgU5sHVvzxIKPLKWjzZl8u+ag/T7YKHOKJ7KTC2GBLm4xV
	 G6UKqA3vugVws+6EORGIarSIV925xRUelPLIoG/EE2vBBEiOtndOW+lSiRRBmHDKWe8Io
	 d2jDyymkGlEkWERXO2UGgBy0KmYvpzF2N7q1RiTFisK6WaP2LIcpcZWc3oRjKm6pv/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
	b=y6xq6yxRz6q50aD1fomg/oWlCqfjfFhmd3xNF6J59Gcasuu4L6dRt+DO8T1oqqIeJZqc
	 2Xi0GFlyre0Y1q3Azfvy5La8P344prscujPS2iNGEFgfXwkjj9i0Rll8ekPZrI5WlabZx
	 wgwJY5WxhHEW2lIhkpm8/MQ27TG+Cdb6aSnca9OpHnnsyZBnCh0E1oTBSUB6EiTSavyKH
	 KuyStztXPS6rox+Jx+/QyWls2EHptS7ibNGeETn1yRN/hZL1f0KZqQHl9kFVagJ7UZ/NV
	 pXCo+uieKsvorC31ihwFuUbiwt3w0LUu4Hkz9EzKVWvZummKSAWYEnBTGWMlig3Hiqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F87C606A68F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F87C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b502b9b702so10844917b3.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 04:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820625; cv=none;
        d=google.com; s=arc-20260327;
        b=UOszp6HKuk0MKeZBm/RDqthGxF7qIr7jyQmaH4yr7D2eAfoxrijwafAZA+OeTlWbut
         l/8WbdsQCR4VeGbBOxaJujReL0QKac3m1PoLI8OyL9qjK6hLR0O7Xikr9j7kRaZomWHM
         NbncQ0pymp9D6gmzjsxnWZBp61SIYGKYjXo+iDgmxhXXsALUTGAMLf5cJsUQ+G/dJoxM
         2v7Nq3BqfguCKc5OF4Q1D11d0f7oLbUFKbV/MG2+PifWkUXw8fF18jhDS8gKmMMDIy5p
         lg9zEVmY86XodWr/vRvkloNqmbDcvZI2xX7C1IVDb6fN6W7aFqGtHgTDjc+iYMjFfWqe
         s5Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        fh=TESmrl66XijyZAxoJp2aNrBs+wtA8EUiSDgL9LpQJUI=;
        b=Tnl3OTFicr6kt6uscqK2WWfXGBqdL6tZJI1835eqT5h2YuBp62+LpxvoV5GEhr7eM9
         mR+yD+c1wYQFBfVjfN5ET+8TjuXEEp+E6pV+5+iP4FPPo74mFx/8hEJop5mGMeUJXvqn
         hmYFrcRmTOMn6OynZ52NKJs+A+8JvbclbOn3kQ6LElKp5jPVyGKHsLwyRjBmr/5JuOyd
         PDdTo9fVEDcxqH2MIC/mLO0bPNl/VPpsut2w39/jm1/7wLhcDLe8vqM9A6PQQWAnpr0p
         pTSgoUAeveS1miVzYrE3IiCvfFVZXtq/Df9tk79XOoWDDU0hhRE3ai+7GIXH5Gom17mL
         v5NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820625; x=1797425425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=T3IqWswBkSrvih/SLAJGcaqcopSkiMWz4xZJaXfxAwiplE5XfV3C4vwwWbbZkQd3Oo
         z5u1Wzc4du+OAxFud/l9BVn8gwb4U0oX8qNo+3jTQxv4lQtLNM/paXoigXK5yN568Hny
         Q+3rbuWdl0iLURjvlmA5vTVXYjoIxYMsxGPx2crpjg85GQ37cmVSiSwy7+zH9fXYmuNR
         e9DoPHc9ssffNXVk/2P/Wm/RBlI/XlZtOVHj8KhtI3aC/GMpgG6e3BgTFXIyT3C2NaIm
         Q8RRbUQ7oG3BT/1T7LdlJ0agVuWb6js+QQ1o1hlJmZDzgA1gP4t0YYkS8rdPhM2Fe9Eb
         wnpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820625; x=1797425425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=mzR9NPVUbE7HDyjb49+uEQ76qQrvvPsCR8DSbA4oHx563ALtmm8xzceO7ODQORDQ81
         foT+dgjrTPdkKqlQuf3qvjuYRRbApvXp5zZAPGDRrPdR+6P0gu+TzNCDY4ucgU9EiqPd
         Dk41Sy4tkrlQ7wbGih268XG9OKcIkmmdINeFgM0uIf0AzdZONHy8FcIEUP+F3qeUX893
         vmKHvV8BdVEDEej09V6aHqXQnQRGX82/6WZnoZ6aukj6WjV1+MxWN9AuAP4NuxwiUN+S
         w/CNdzuz9hmbqQo4ChyKxe44mOkJ4lzthfybIdvch47eTeY3+UatsR+H//EjCfyaUcbs
         2H7w==
X-Forwarded-Encrypted: i=1; AL+hErHlDgtUl+qZ35p1jzAObXxuKmNYUbBYbSv0lrEJaNjLnNpLzzmVTHQoDR19F6x3ojPpM4Ulh84rmIK3@vger.kernel.org
X-Gm-Message-State: APuU4Z/K/CGJzEMItv227NfumsD2OAwJ9OoJcgRDG4NfoHqnSvY+J+ZO
	i7S6vKJ9spcYVu+CEZPedVVrmFgvvf1C0Dq67SgvcoYrbyvRxiQ5Lcptr1Jg4KMa6xt4VYc2s8p
	oNG8ojeys0DiWzc6AqKWWm4R8ygGibCY=
X-Gm-Gg: AZFdTZfGruiEesTmXMVcbqe2sQRulhsf7WtOaENb4oRdsQOctZDSa9iTEPjnGkloyzN
	LAguACfrCyqelXCD9taHk+2jbbx2pHFeUOfsmHVCh1YCxel4uQ7e40AIXV96PaL29HkbMDVt8o1
	7YwRNyq8Xt20dvGBnVV+YjxRJKGH29G47t93aVUcPWrY9JPQ4L3BwQQU95yspb4rrKu3f+sXHXC
	sPC3ecg/AOnJAph25x+ibeQ22/82qxXyo19xfW2N17ZUZDjbngBG6EEW4wmc6kiHbiC+3p2HOi9
	ttjvW4KreVYBgdF/RvAnrKrfMzqB5jQfT0+OAdANzKHkec8hwwDUDoy3nxEvSdS3hW/1tUyhy3u
	DWj6tGEqPLYDPJK5Z5ifUGNI5CMysqSUyB5m6sUNWlsw4JtsT/LQiBNbl5yS1BfzHSMHtTnIbnI
	6rAMP/6jipzGz/rknzRc/gDNsYO4BhhWeHb0Dtzbqzs0C9oDOpEkXCw2HrpaQEqYYk+CtELaKmQ
	dzs7/QTCMfG/1A=
X-Received: by 2002:a05:690c:c50d:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b735a55821mr8169117b3.20.1796820625450; Wed, 09 Dec 2026
 04:50:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud> <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
In-Reply-To: <20261208-endorse-bazooka-046a83f79a0b@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:50:14 +1100
X-Gm-Features: Aa3M54qm0yJiOdqSzbxrd4o7rZZ5MSXn1k442XBuY6On01KjREOYhSP34dLKQ_0
Message-ID: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor, Krzysztof and Rob,

On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> > Their current lineup pairs less performant SoCs with the "cheap"
> > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > trackpad for business reasons, but this is just a heuristic and not
> > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > with Rob [2].
>
> Yeah, I figured it was going to be something like that.
>
> This patch seems fine, but I would like the country code default moved
> in here I think.

In v5 and all previous versions, it used to be in here. It was then
moved because a "HID country code" could apply to any device, not just
this.

As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
indicated to me that the country code may be better suited to a
generic schema.  Could you please discuss amongst yourselves and let
me know which is preferred for v7?

[1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-5981a=
5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402

Thanks,
Michael
