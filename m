Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659687;
	b=bxnTvshwB8Wr6/0KSNwaqLDlJ16HHH5yG+RIAX4hNbsi+3Q1827WAjTgAN159I/nls5A
	 /RNr8qQHBe+q9s8Rs2agNqWSfk0UnUTZmwQiWjFZwOkCdBvJKfohwiWGYcs4vngAP4E7V
	 bEMZZZWyzkjo1A0SaR+RCJaoKkI6Nyo0Zb9HRl+a7txRmV0fIlpWvBXpQNkLTIQMlGKju
	 3Vy+JLnW3s7HRRfgRHZH8g81J5Pbw2WYfgkySzB9x8wYKEJjI/LQvfJxr9tFw1NJbc5xr
	 k5hJcANOeYByNeSFeG23GFjJxb03J8B0jXrp73Fr52rOz3cP2EEspY4g76T3D0PNCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659687;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	b=E6l3CD2epwrsHtxuUXE6p9uj49U0jxZxz1U7cHJ+yBdJXh6YSyK5lHhi6zdMZjiQMUJH
	 HGog5M1AYxYdkszyL3PCtbolR89pOpJTgeFsoV6z+mnXQiGe9mj8K0wTdpdxUIKLxGxsw
	 Pec6l0bFb8COBxBNIH0XFbk+4nDITl/3qCaJ8dd/U8D2dSBUDP7dGB+DL2BedDDqGcwFC
	 5lrru10tVZLqLTquC3LQcynkOF0bhrTM2DSxpnvaKrorZ8fHgE4c/CybTeM/9bLzNamcN
	 R6igVDBhgwTE8f3nYY8gv7jq8FJNchbn9mdw95S+NgUv+KK4UZ0kAePbfUPQuJO5c+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B249606A68F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7631F000DE
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659686;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PyIuw3VqpGN8T28E8t+HcHJfAu9PwlEx+KfLil61qKxa39/gPdh6la894zUGeXw04
	 3pCoWdYIbPxkE80mSK+7MNLYuvMEDpI9wl6UdRfXn9QW9Dx6M/d9KqtgAt8uDvj61p
	 dk1MnNzw3lCp0Fzr8/Hc+Y1E8exGevSbu2tg0+6xwtdwovlt1C3/PCcYSpXP/ruhL9
	 fIIp9mqmsS3wcPA2kSjBwalAkYfMghSEXS0yViM0d2Ifw3q3jZO8xeLrkXGhhTWiKD
	 iuGmbKD7ruROCJgcpV6RvMj6uN+tTKrqFm1hwvccT/Jvg/FVEcuQrnDBcLFlDvYMOY
	 LDY0OYjD5b6QA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so7789701a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 11:41:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5krKKRUGhzY7wpNppOFBWMlcSYJaCNGZC2x9dT0tOKrAvP8XB1JJN+kX+agVUptnCh4CGbi9RHt8B@vger.kernel.org
X-Gm-Message-State: AB4q+uH6gvV7ynHIp/qNH5TuBVDIefCX7SWZmL6mZgCNQ3TuUBn9NOdp
	QPsIhSh/tKdp35K0M9sdfPwwTzxGCa2VaKy7oO014dWK4hXrI6yC0lTFAroIVXyn0c2G0ziiLDc
	kGB8/sYJyPv81a/END97HNeP/STA5DA==
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr14120749a12.15.1798659685409; Wed, 30 Dec 2026
 11:41:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org> <6B0934D3.3020302@hisilicon.com>
In-Reply-To: <6B0934D3.3020302@hisilicon.com>
From: Rob Herring <robh@kernel.org>
Date: Wed, 30 Dec 2026 13:41:12 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
X-Gm-Features: Aa3M54p902_7e0LTZmndDwxYEcGAKMHHbbgedjRA-lloEHDoXVMUTK7bKh5CGOU
Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
To: Wei Xu <xuwei5@hisilicon.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guodong Xu <guodong.xu@linux.dev>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 1:44=E2=80=AFAM Wei Xu <xuwei5@hisilicon.com> wrote=
:
>
> Hi Rob,
>
> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
> > Another batch of DT schema warning fixes for HiSilicon platforms. This
> > fixes most of the remaining warnings on HiSilicon platforms.
> >
> > It's best if the whole series is taken together.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>
> Thanks!
> Series applied except the patch 02.
> Maybe I will send the PR in the next cycle since the patch 03 depends on =
patch 02.

Sigh. This should have gone into 7.5. Without patch 2 it just causes
some warnings, but it's still far fewer than without the series. And
IIRC, Lee picked up #2, so when everything is merged there aren't new
warnings.

Rob
