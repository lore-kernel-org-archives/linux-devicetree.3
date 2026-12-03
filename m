Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301410;
	b=Oyr5mzw1qFOCN/8YcflEe+27Cn9yXHfgv8uK6iSyP0HYQXuoQMeMn5qheBM+tlvl/94H
	 qFpqvGLDT1Rgb3nuxSv5FMgcY2WBmqEs07LIKeZAdrVCr4tc35e/egnvlCmA3O4vwyydo
	 SrgA0UC6pnVDn4fPV33S4i2gCKvi0UDSMq7y5EhWDnjOaTqGdG3s8c+cGWbnusBVUkLwl
	 kOvAPuVwa5l4jzG0JYG8ZMEmM40VrEtHMnmObhyZFGz93gysKm5tVtD2UCJkRCsU5R5u+
	 BsyAYlnwL0hTS91HH9tMjK0pSCt3stfkzG8ePkgHTgl+b48d/+L027MWflsRUs4CjOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
	b=Ud5WCVYoLxOrF3hmRt20GHZqP9WtPWsMrSqg+QeHL7/zFZW/rLY4Eh086U7cK9DVR+xn
	 XGXIFZdk6ehMegyXEnXxRztAgt2OvzWfZ4+ddXQrRB0Mb1yiTHUNO4mUuQlZaJHnHWLrr
	 sXB+cw6xx0ND3Mz/N1rMCJZEGkpter8XtZPN+IxulG1mk6J/cbS3JgdjX1UBnF376uQb3
	 TsgZGZHOboD+hPlSY0dIjxS2+KNDporeYuHtvCvwIASItiAus/70+qrp9pqkQ7TpjEs0P
	 y62i1izM6roO8Cmw07CEXlnYfMLSwDke5T84cgs4GvhfUG6di0jC3aUsYwyu2+KaFFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC65606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC65606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92125687442so136941676d6.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:36:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301409; cv=none;
        d=google.com; s=arc-20260327;
        b=FP8lllI1Y5TjL2s3zqH+uaB9fPoHF4/VSXIr06syZDEOXYuOCsqrzg+NorQtroXwIh
         0iPSlTdv+FRqvfmQZgybHZVF0DUlRiGlCj99Ex29BqmhDCgKwCDwYSqVVknvIYbLAriB
         xIt5L2DcZijhcTHJby658O/J0YUADJQo5IvLWopx3+vk7JdaoxRAIKx8yaa3+78iOID7
         OqfIS70joXRiKaErInbJvdvONlRsHy5H+tHTK7ouOjzs5QZP0lDek1vAAKSKK2oC0Yti
         8HJUTunpEC6iFIwfeJHksx8h+jkgVUyUNJ9MC9A7NsSa/tziOOpt+bRmLunpdQnKYP69
         pQfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        fh=7zMvjM8k3Lc8nXJHYcj+3cHDfVt/b6pJoMFvvHWNHnY=;
        b=HzeJp0zFfYQ7gsSHLpxR8zT8Pjx2NaHbTJK7AiH6HCpQlxkay8broJZTe6cnSdry+7
         8Wm8e83i9/KQO1ERAt4vRaP3MFzw1CB/1LR4jJU3UVV/ivb6iPjMx48nnmDdtw+xgiCw
         gM4M8vmaFGc+fNAgUmWoPxpJunaoyCUJVTvYwelTGcU3NO0PgVkYtL74GO71HCL+FzhH
         F8sZTnoBUzTUgXNI5dGX+i4XwHw0yUk+zad/B9YWQzGo5Z3VvAyYgdjoPZIGgkqKw/++
         OmZqek8PveOTdOiVazdmh5dGZ4lEw5ZUPpvXP+m1thuVbd5h+f3G0JLASnZiXvC6zBrf
         Oaxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301409; x=1796906209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=q+vDXahc0At9fVxwqeTstf+12r5atl53ruJkMEM8353Vb0Im58JV+gXX8bqGzwP4p5
         q9SgReLOa9akydnwptoM7jbhGYxBMQxW7gXXruW+0l6MbDXxNFMsWR0gFulJLlDoxXx4
         /uW8frDWX8rfiPZ+o4qz2uhq/yPCeJ0C7jxTkOoLjiFAVufyPfnTpIINCpl6e0cjvIo1
         s9fRk2MS615EbOTGN/qDfBJlPkfO1Y3KTCOLYsLYCUasThjs/OCM9chR0eaiM/kkd1Ed
         E5L8G/vgkS8L03cld6wRvczAA3/lUjOtM/MKhmHJlyEVMzRQoz0hPeTHzXfx7t8WcL8p
         FI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301409; x=1796906209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=G5DUIrmkfPZsCXg7v7qaoSwW4Cv0RVV4d3AQDVuv+X8/9v4xEJXBd3Vv9T0n3SXZ/p
         TR6TirUgCLF9ORRY9XmGKrJxgByEfcTO/dfC/nP1G1yWqkYU/siPA9fFPIUDhnSgt/N5
         rZiQmru8Ylzf8v1CE2+2cdMEQbmcxC/0CRDw6KxiuWfhdBQPRCj2KeuhHaBPeW0+gZ9U
         fFmqwnlQGeGOgku+BatUp8oF4NEPaRr+PANDLBAb/4y3LvX5Il+XiiQhboPrUdovhQN2
         aYCGT9j6Oku8Xfj+GUKP1qSO0P63P4aqqeUdHIO5fPa56H5SLCcSqaRDcE7chL1LS+I1
         6IFQ==
X-Forwarded-Encrypted: i=1; AL+hErEAWtXQNsaRQRXpg6lGpCHJlxevc3vTKOpn3AHxtjTjcgbCl2YSJkuD+P2+od1tPwvvAh/J13wqsyNi@vger.kernel.org
X-Gm-Message-State: APuU4Z92XQw2DlfVGrMobvLX7io9ImI+rZOC10x5enMuf9huJUa68Tzr
	Cfc4U9Xq/qneCslTp2uHin7u3dlZcOUfvu+ost3BO2MF031Aq+Lz+P0es8xipcN1m88PjxMfabv
	SxomQS6VDCvtt/yZLBKXVcjvXaUo3qvo=
X-Gm-Gg: AZFdTZcKsPnIoYzoDpOZCVPKmyC6xF0/7TXJfgiwM2rK0+mmioG0PPkiwDxXrG54jOu
	ndOH+AgnfwytVbMxw+FnMoHyNGovqh+ovRlmAe3b1gfHKHi8p3hr4TeGpfK7UdeG7FqYQ2owVpg
	v4mR9/De0fBWO20OG1WzabdA4scSSuVypgThHvbtEfdYYklNK0CRaD5J5HjZP4Pr34E1hOOfbKB
	TYSrvDtz4nyLJlXVd+3FFYQAqveri4jGZ0AD+OPlNjjep2l3aoqU+KJ9UIkI/SNZEgRPP7LvWBw
	gTR8qMR3reU+W1sUtgRoGWJcJOW142X8GZqeEyeG1SjKU2yuPH+wWWMRWPVNRjlPC7X6LZWw8B0
	0iKIu3+acW4AXdHMF1ZFPvigb38w0V5XeOsQj5g==
X-Received: by 2002:a05:6214:430a:b0:921:74a1:7e1e with SMTP id
 6a1803df08f44-92174a17f2cmr608009076d6.31.1796301409244; Thu, 03 Dec 2026
 04:36:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261024110437.2851275-1-lakshay.piplani@nxp.com> <20261024110437.2851275-2-lakshay.piplani@nxp.com>
In-Reply-To: <20261024110437.2851275-2-lakshay.piplani@nxp.com>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Thu, 3 Dec 2026 20:30:09 +0800
X-Gm-Features: Aa3M54qNLCHoBUbKPSOcvXZ-L3J9n8lRf3x73GFl12LCK8umHUAEj_JwqlgjsWU
Message-ID: <CAGfYmwU85o1JWUKujGzCNDonv55w+5a6O9Y_QLarAzVWaz5WRg@mail.gmail.com>
Subject: Re: [PATCH v11 2/2] rtc: Add NXP PCF85053 driver support
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, pankit.garg@nxp.com, 
	vikash.bansal@nxp.com, priyanka.jain@nxp.com, 
	Daniel Aguirre <daniel.aguirre@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Oct 24, 2026 at 7:04=E2=80=AFPM Lakshay Piplani <lakshay.piplani@nx=
p.com> wrote:
> +       if (pcf85053->is_primary) {
> +               bool claim_write_access;
> +               unsigned int ctrl;
> +
> +               claim_write_access =3D no_fwnode ||
> +                                    device_property_read_bool(dev, "nxp,=
write-access");
> +
> +               err =3D regmap_read(pcf85053->regmap, PCF85053_REG_CTRL, =
&ctrl);
> +               if (err)
> +                       return err;
> +
> +               if (claim_write_access) {
> +                       if (!(ctrl & PCF85053_BIT_TWO)) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, PCF85053_BIT_TWO);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Ownership set: TWO=3D1 (primary wri=
tes)\n");
> +               } else {
> +                       /* Relinquish ownership (TWO=3D0) so the secondar=
y may write. */
> +                       if (ctrl & PCF85053_BIT_TWO) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, 0);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Default ownership set: TWO=3D0 (sec=
ondary writes)\n");
> +               }
> +       }
> +

Hi Lakshay,

Thanks for the v11 patch.
With the current implementation, write ownership (TWO) is set
statically at probe time (and defaults to TWO =3D 1 when there is no DT
node), which prevents the secondary bus from updating the RTC time.
In our use case, both the primary bus (e.g. BMC) and the secondary bus
(e.g. host) may need to update the RTC time. Would you consider
following the approach used in drivers/rtc/rtc-nct3018y.c?

Specifically:
- Leave write ownership to the secondary bus (TWO =3D 0) by default.
- When the primary bus needs to update the time in set_time(),
temporarily claim ownership (TWO =3D 1), write the time registers, and
restore it back to TWO =3D 0 once the update is finished.

This way, the secondary bus can update the RTC time by default, and
the primary bus can still update it whenever needed without
permanently blocking the secondary bus.
Thanks for your consideration.

Best regards,
Potin Lai
