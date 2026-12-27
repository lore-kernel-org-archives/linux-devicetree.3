Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798387867;
	b=x7HMMen1Gc4pekfwgkUHXjVhte8ZzveEC0iEqdcj/T/GEtYjN+O2QgZkMGcL3cnQOsPY
	 WsYA9hTC6U//lMDp/bMnW09EhejFqNvdA29MTgFshu3f92E4hXO7wBEVBkqRXvW8nNYZV
	 rMD8Ym9V8vfgTDsk6jE2JsM4iuOxAkinwgeCM5IouAeaosMGTN+x9a+ahdNFzINsvjJvg
	 GOmRwfo74tt8SBD7qT/aOsQ6do+cvIrf2Y8ltur6tJHbQBO1rI2ELmjwLYVUSTRtzO86U
	 gAs7SCSE1GIMKly8kwT+TMhM0evYF8TFVPVB1no/VxKIx2FICPlOyDdBUeNtyI/lSsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387867;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
	b=GgNMaB0nB13ZBmuBD8A81yIR6SLdmi13o7fxDlhe6mFKhtwDPPkpXxJIyk0tHgyds2rc
	 F1Z2Kv81VIqrufiptlOBhkNFWsz/xW93SFEFnKdzRfffWAPrzoxeoyEKlNwucdhCaLYAS
	 O/iWFZDNS9sHva1L0fgcm3stjtuipIiWEFdqnR6I5WqygFbDi3hBHD47bTPTlx/xVWpyk
	 lT9G9ltsbrbAKsiZU0El7US+YNyIUuwg7HOvTdnnY710oIi1jthPjJaAilGjRjqzhpqzN
	 L7GuPSEGdndf3XPFE3gGx0SdcuwHqoVkFs5OPgKrKM3a6sXBAn1vpHJDqeJ3GVXlF2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C7F606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 16:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681d866374cso4366928d50.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:11:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798387866; cv=none;
        d=google.com; s=arc-20260327;
        b=LU3N6h4VXi+4OFLv7MaSWxIqky11v5JFT01jp5t+hCcQqE7w4CJPo0V5JY0rMdn4Hf
         rAKr633kD3ZzsFHRDp4C4Bhuwnbh7XSv957mxYiYKO2VLBZ7MiXPL8ir4+Ah9b2MUSE3
         RNmP0sIXd1YnZt7etHYS8OV3gXmP3ZTOLTMvupONnoOos8vfrLwjBpqJNMc0qFbXovSa
         qeo62DzXH44SYQ5b3qsPimI5S7cpEv1epkMOZEVJmh/oRhg5MAbt83LHoJ3uIM2rk+im
         0Bf4qIEO6W8KYoOmeWtoN7ku9R2BUU4R8yS1uzoIaGS1FqeSoOWjOrtnA7dTT0RXm3D7
         8/Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=ZNq+w8Bvs3p9/b769Z4BcpnRc0fRCuBmxCcCjrIL3VgBaKIYeWRXE2tPabNMKTKHW5
         bx+q2EwAHWJ3u6EPJbuyS/2lZixiJrZq/2zucw9WWHU91lqt3HEzvI/uLUjNPi4ufRI0
         2GMQs1u3RuQtj8TXul2vHoZZ4kib/p5Di96Xpqq2n5fUOUPkVKZ749yje4Z59rydM+39
         TjkTI38pMw0sv0w4a3ZW+e6ADiRJ4WxC0qWVnn2tR8bK4VzpEROtPoI6/tlW7W+h3FZ6
         IpQDMMq3VRdxRNyTpPHjpPnjMn7kaVoJg00eH5j4mW/KkehwFTkRh/CfMMmPjVyoQ8gF
         /11g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387866; x=1798992666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
        b=HZyH//oonmcegh2geclBEyRIVK2Y4LAQkBi+CbcOLEONYExtMvRa9pxFxodXL+DwW7
         pd73zs0r2XMTfpEFLqQ99ITguKRbWlyk8YEeHSuw3MDvd/BTDrGy+Zi7kNQo94qhPUN/
         p17xwILbu4Mw6hx1HW8jaXIpzVPq9ER93+7U9pGXpZc7ES3vM9zYEF3J/rD82lEDbiBK
         7kxPs8x8buSg1Z5NjIFH5eriSHkKmFpNLLUWTl8DjHpsBRywzrTFNPOA05lSVb03u6Yh
         R+i7z4e0iQNRWSPSdovN5gADXHbBdKG9mxvdJi7AjImjfKvRjpBwnmO1kdYM/QGxKO/P
         HxVA==
X-Gm-Message-State: AB4q+uE//Vd9lubIXdQbWPCVPwstQDtSxqsvuorPTdILRB6MrWA1j0Cb
	xDi62uNmWLbZGB+nMyiESrFIMc9J9Gs5GcctBu5wE/QmMg9KZ8GKtuq5LIUmTkss3e19/xKP/p5
	h1NKJtLrQtnt66kPgju+BS6Xa0GhzYcb2AVHs
X-Gm-Gg: AZFdTZezmQhJCDuhVbFKspU0EtuPO4pHkVpxAHhzFoBrO5VaqvHdLNhpJiG+Gm5VSsO
	SUJ8SSWv7PJOqXqwo3eo3HKxtcCvtL8+ORrtR+XHILXCi+zYAGXQehIzqKo7Ax6CrfSVlnXxmnj
	rhHTcgpu37hUEGzxpwi4yUc8g5pyqiCZkzf3uTPo/tZWFn7sKAii+/fD8e6Z8WuuqhEfBFrGbNj
	jRqONq7vJlMU3u0UWatdKwFsz3YQPaNkeJCBtLcDJ6PXlOU9agEC/T3tWbfNqfUvyUyGNSDRS0w
	kZRL/LZ0O/qrjI0rW9nsfLjvIBmHsoXiUx1v1MX2lOwT5fAJAnD4mX234oxbEbThVL996tOJrKJ
	45i/O/S8thlo/CLsGYCU+ui26qsp51GdEcxnTCFsRaAFbG+IJdmNbcyIvITUUTTPqzKJL7k6CqP
	svOmqqh0ehD04h1MmJ1ShD11TINP+0SBg+RrYLpQhbFCO1lw==
X-Received: by 2002:a53:ee5b:0:b0:681:de00:849b with SMTP id
 956f58d0204a3-68208c1883amr4707742d50.34.1798387866237; Sun, 27 Dec 2026
 08:11:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com> <sashiko-outbox-289654@kernel.org>
In-Reply-To: <sashiko-outbox-289654@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Sun, 27 Dec 2026 08:10:53 -0800
X-Gm-Features: Aa3M54pCb55-CZ-n0BcdxhKtqw42mRqiRu1Jw2MZNuJmeL-OfH8YV6a1zADRcHw
Message-ID: <CAKPOmqNPHzrbcEyZgcbA_0WYfO2xgawy1UMFWT4kDHBU7joYPg@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:38=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: rockchip: enables nonexistent HDMI on NanoPi R3S

Good bot. Indeed:
https://wiki.friendlyelec.com/wiki/index.php/File:R3S_compared_to_R3SLTS.jp=
g

I have the R3S-LTS.

I can send a different board dts file for that in v2.
