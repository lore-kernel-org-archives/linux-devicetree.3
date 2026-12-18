Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618672;
	b=3/LZBKPGrvF8+HfeoQEkcxBEQBinfinv+PoW4uFTZlqTgACzMg96zJMmGiYmOyOJ4Da8
	 VHxwZ2h4xuyvaobX8rBB88YSUBXUWERijqQ/Z9PT8BKU1g3q0zp0bQmzKgS/CsVA/rtu8
	 kffS3h+u4GD9egpl/dHCLMWDsg3q9OajhjYzioIW+UP4X2EUvdwWY4JXPyisenyEImXQs
	 65wEYCdGihPC+z8Gbu4WHcA3fZUet8zk7dLl/k/UfDZ09NO2HA669RMTP7+zB4cSCd1mi
	 o+qvLBpXPkHeOjk03mU/yyEJDvs5eyo4m7FeoBSxi7dqZ+H1VKlnGyh1lLKFa97X8Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
	b=wBTwfgWoCQL3JSH8dqCd+LVttIHZOz++ERtMZQsuC2hDBv8N3y4TZwTwnJhIEinCXOvv
	 cj+VIi6QHWGWNLbRocaAsgn8LjUv1jVbZsz7/imcbRlQqEx9W33whLRO8xBZrACFi0Iiv
	 3Na2pitluBCXkRdN94grZi5x++j3Z8Obf8+kr7xCaZc3h0But78odYAlaxuZEpaSlFrHz
	 +C8d85AQvcRFdRerNv3TGi3zuGtlyaOdkFSMHPzXw0b9wDJSSxKbqzAchVLKEejzUviZz
	 cmwhKZRGweqp+2uN+/EfGELIWZPl+jojCZokN413OMeCCiupXj0iOVEV8AwOL6N0mLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C55E606A339
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 18:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C55E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50e67eba848so865453fac.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797618671; cv=none;
        d=google.com; s=arc-20260327;
        b=dLxY0MGNZWqYVlUNrsOr+qdSV3Dna80EG89nzoflMCDgQgxE6K8AJUj6zdIOjRuJ7f
         KnWYW17j97WxiQD9fUxHaouawaFL4uXTgTfKkZDZjdqdtFC+6FcIUV/JCmyTPsYFnRZE
         wiq6YCVYVSa9YkIQyq5I4YG3PSOBhpycXB7oC7zqXh5gdF0MH/b90jI7O+a8BfVFEYg7
         csgA6mkcMS8NOFTyB2v/l5r3RyKpH/zEVnE/lBG2urohmXWM2xx+1zAnGyNVbNPZRGWi
         gsThz1hjZD88yrjldOJhEJDI4Nat4+1LD0F2+ujRln/I0uFxVUlpxuhm5Wtu0++ylBDD
         t+Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        fh=M0t3VzXGKF8xn/7G299gSK+IPPio43Is+Qe0yS+VLRg=;
        b=IJeFoaI0s713bwefSrGgt8cFR6FZNF1IoTLvaL3DcqjalZy+kKig6kHxAqUXWvtxJ0
         gnoLvSJ1+oZo2Rsk/nwS9pbxulPxNAS7vYJ/mYAo+edamX0oq431+fajGabu5kQHCCOA
         yQVrIBpo6JMvKszlzGZ895WVjkwOtRlGR+vcMcn3yjDsq8TLLwW39yNU+R37qmmONzQX
         gfCjU+vnr24W8mrygfPcomAf9EivO81rDXVgLrqlvRYEM8V2AbIKbx+snaSOg9+czJ3f
         zGV+5r208KaLq1/Q1YXEMDWwnOo8qrVFCDSWUyOXEA5S9rKmM8SBPu9BEUmLv7uAcBnp
         x6uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618671; x=1798223471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=Agho7FgmvCeWDMBFEJrVYFuRxF6vfnOfki87hRho3j2zOqMU8DarmLHIianrq061Gw
         FCR8/7KWcSh/0rVa/jxjnpjbwurg+BP5eFpII+k+//9d1C1dO0ETHRezfyX8bKOq2HIN
         27XK97QsclgH+eea7QCNj66WNu+XGjAv4zFYw/WaacN9+uQZjvKjQmjgkdk8LxLK0nec
         Zdw275ouJ7DPL/nj/LYs8yWgAsmdPSQ/wm2kG33vTQAW4nA63XvQTu3vcxA6zYR3RFQq
         nJDVo/Jp33HZKEY2SbUbS8aoxrdj0z49cArKvAfhhDX+l88VyAJ96YrhiY4gF9UuMfkC
         cJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618671; x=1798223471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=g97QRGa4ivxPxO3Tsm7oHZ13Gh4RN+3kjSDdPvkENcJLXH2SKXlhoFH/Fex1w4vAe+
         ciCGfJ/9RKjEnKkcHVPblwMN5Yd4C2Rz/WyPbSK9rY23J/RJCfrBbZAWXLPaL6OfYgme
         u+sp7Fkv5AD0LyMMo/xxGriFMbl3dOxJj60dAqKl6dBMS+VoG36Ox0mMGHM+TnKqtT7M
         u0ZG7YfIzm9E8GuBZ925ah2eV7x8VycD5SsPww7OC0SgVVnxq6j3Lrk/ZuPwOrKFoHY2
         AyewGglgLqdoGOqxsJVp4gbG1+LAywAWDq6yffeFx39SllTkNmQklg5CHLmI2l+AiPw9
         ZSoQ==
X-Forwarded-Encrypted: i=1; AL+hErElYclbFrvrbrtUingRMnnCxg+0yy3x+Ea8+SycdYvoLdDMrXjEpFzokIGV4Uopq5EARvlCq4GnNhb4@vger.kernel.org
X-Gm-Message-State: AB4q+uFZLElSwLGqWajBKlQUhQBHLwWlG1hzG7wnqd5O0gs9ElvwHG7g
	9+VQhDxJvR5L7OXO6NBHZNFgSum/vUC9zFqGn7KVo0leXmD4wymtAIi7de/C7vNtMRok+SKKquC
	OTohN/JwZx2gz+Mk1obKkaaLjCtt7ozc=
X-Gm-Gg: AZFdTZcvWb+cyLqovEgl/UTVreTdocf/q8VXj+tCqS3KltOs5lfMANB2m8RR7dJr9TS
	42Ps9kKQVWdU5w/JyDFKBM11n8sbhsFN7PKzRF0NH/X48dWmrExyghger22C+lw1JPK/B6/Z6gE
	41/0wR6HjCuxEWKghKuIKMupfStOMmZD5AV1Kp/m2OoOh9P5lC2PMJB8kOhnamiBDEgwdcQOjL6
	MB7S2dHIezDQQg5Youhr/LJbblQ9zYU2s3EInheSnRT1vnI+VAvSa/AtfDCXLfvJMYX43VMwEQO
	I92aHfeJMUwJTPDXP71KT6p4sH+wkoQkgwM0g50WL3I3kcYQAgNf8Oo1BlQXzXLqEO6b6TcExHz
	cR+NW7v9MD9H5SfFGasQwawr41H9aK9vpWEA0Y9H+qDAEnm3Z1qJ3UNanCeov1WSEaOjwpC69t3
	OftuEzVXh2iHwLBffEUxHlIKqC4OutreCe0t20o+hWjl44A86P
X-Received: by 2002:a05:6808:670c:b0:539:e1c7:c04b with SMTP id
 5614622812f47-583c07c055fmr2413087b6e.51.1797618671221; Fri, 18 Dec 2026
 10:31:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-2-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-2-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 02:30:33 +0800
X-Gm-Features: Aa3M54pKitRzdJTHmCfEJjFgqDNHcgigWNuvujPDkXNwf78GeF6qlt1GIeKbncI
Message-ID: <CAAXyoMMfu+z21JwE4UNW4NXfjgerjxfhpnhP5yRa1+cD37q4dQ@mail.gmail.com>
Subject: Re: [PATCH net-next v19 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
> +{
> +       if (major =3D=3D YT9215_MAJOR || major =3D=3D YT9218_MAJOR)
> +               return &yt92xx_series_table[YT92XX_MODE_YT921X];
> +       else
> +               return NULL;
> +}

I'd rather do

struct yt921x_info {
...
    u8 extmode;
    u8 series;
...
};

so you don't need to embed the lookup table in the code and eliminate
series_lookup().

> @@ -18,6 +18,7 @@
>  #define  YT921X_SMI_READ                       YT921X_SMI_RW
>
>  #define YT921X_SWITCHID_NUM            4
> +#define YT921X_AGEING_TIME_UNIT        5000U

Is AGEING_TIME_UNIT related to SWITCHID_NUM? Better to group it with
other constant macros.
