Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674287;
	b=MEkW5e8REg+YesTkSQAj5ptEKsh2V8hrdsaxqE6BH3P/WGjcahK0Y+yF/fyT64QpCYOl
	 nGG7ZBO2gGGGA0kwGkCMOZeUKLrw0S7mjvU83S1m8z3CuUznjzWG1bE9qpEXbt6nPOOHo
	 ApuqU0sedApztEtX8lRV5GoRZTiA+HXbATnR32/uwvpc8cpRlMH7LOssHfnYrTQ93fGA0
	 Tn5G1fafAViEZeFrfQb1qB1GMZgP456swJZxW7+56ohpRN/udTZeNeJa6iRavnj4HO/tA
	 o9fAKh2VDV7Aklax3YSKa2fOInOB19Zv10A2JlPDHR4ymUFhXUiK68YOcoIoBTPcCqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
	b=lGC0iIcHaj2bK2DxqzJCUU0j50xvYSEmRAqK+vdJlIyAzi9N3Fag9G3YfwjpSN8nrHS0
	 qt25po9dBdlZJNclP6aAvNdAeaPhvyviqm2vX1n2N0ROWXPsdnLwstrXzDH7iaCoTZtVB
	 rUObIllhQ04ZwIZr8bQ+vtXHWfXsnO64RWIaLWFQ8ghgM50WZkDAdvusSg9nVW/p9Na+y
	 6Z4Qlo0THsjTJn0Whv2rl90aBT6zvLAFWrHkblxjyG5hdGCQudmeSOKsWUjnVencve2OC
	 vl8eMkeJmPSJ/h5zPGAms+vp1ccE6P+8iRJa2SOnbl7mM+KVxszx7p1f4EQayYa4M9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM5yibAV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E82606A68C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E82606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM5yibAV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f052ae3c86so23352285ad.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674287; cv=none;
        d=google.com; s=arc-20260327;
        b=QF6CV4i7yWfzcTaSHnCRlQtY1waN3xuITyOpMMMt0Mk0ssqa8O1e56hbqwIIutrWod
         fGimuy74AThkkBS9K2DfZtaQW8u3inacLB0f9/lLHeoQv4kdi0msjkYBx53MrbK+KuDU
         x1Drbr+aHg0etgQpIr9un9urBOjhrTWjOQDTTSBTUft007UgB5D8bD7Ec3M3aSzTDcXG
         2VDhwNqUwCfYYgzV031zxLFZ3Afl1uItdQXENPJMT1+Y8G712Ymmnk9xopnXx6/fHx23
         O08TlYxeuI2xyJuTT7DXffexhqbKJzIyPTfco+NIPcdgk9dG6Wa9bbuQ75vE/kg8dUmx
         szgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        fh=Gm8SS7HQFcniqskEcoiioDt82NHlqscctNLzW9ad5LI=;
        b=MkgkrYcckzEX40nIRF08mNUw/zl+FYBmSYJLDYRpEyJfFRbzqgCD1Ajq1f+e+6+RZj
         UbzljnQwhqa/FEZd5o7Es2o+u+RyYG/We9nokmcX8ZFumljXcNt2Lnx51LADaRws+ysM
         afoKC/OuDg6htdvruGpiR0j85y7mUoT50Ynhgg6XR0NddcsDWexnt8GfUTnLpkFF6qg3
         9oEIHgHWwIknAXpN5gNNlHFm3Vq4CnwdnoJKeCPN/hrMyTsWdy9Dt6xuRjzc65NQn374
         1koULoJZ4Z54UJ7jpp4ksVAgdVfMqlKbNiXzfbO3/0toPl3Als0VaVs6dQNESSfM/2Zd
         9okg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674287; x=1797279087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=aM5yibAV7BXKELmyzUhJ2EYHyVsr6peTUd7enuZyIrEKKaZ6WQx/I/Zn1LYK05SbZR
         Rv8O7Yr6JVanFL5XF9+LDLo4Qst+DCAGUfhuThLK08j/xgL966KKRX+PrfYho1TUvSJ5
         PbRolozKIJWhYXejGogMKAMyakWabuIRB9t/jQZSYHAn/mbMbhBt+bBJMDe0VkS/M4n5
         eucH5n1bXFOYZDHH6f2FVr2J1M+1jmiFxQQSxCPFiNrPBXftDHfyoX8arF9CyiDSc/s1
         JQSL2McPtKlD5jXYyusH2ebJIr0PjcmZy2ucnEpw2qkyVMi0KJ6MdniaKa/bZ0EosmmL
         O0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674287; x=1797279087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=1qrMZ4o6E+dNdGmCjmkm7ku4hq3k6PAjLbYDJSwHPmdDK7DGjwS2fg01OE7qtjFV0B
         PFBSera8maE9r0bXlhj/rM0QCtMjXAFycDhDd7cDGsZth+euLycEW2UwkHNyYuY12OAJ
         KMDsgfHkJd/xyJjorOXGb583tkZOeFAHLCoGu8NVTFUKq+tuh8vf7jNxWxslvy3Md761
         PvNPWftWw7LYk9wuXhEUHcEUg+U6o9aFZa8fzuTvvBA83LNGzoUSeCn82cvFP7Z5mAbV
         Q5prXGKNsMVaxHW7IpHCJyB6I1cIij+RXTitpl1OyH9AciSV3zwPXQXPRyGmDaNTH0Ja
         BUog==
X-Forwarded-Encrypted: i=1; AL+hErHZHXI/oXPEIZBTuUQ1QbJFEcgTg3MeSCmWf2wcme65/EAjUnJo+CtmKleL1lIwCdWcOR6NnmvuqS5e@vger.kernel.org
X-Gm-Message-State: AB4q+uEyyQmi8BzZlbuewAfqjfwOJCxPCFg8JZHNaLLt5BMtnBMDmLpo
	KMxapZnU9ma9dP0O8ISyG9hlOcgO6ViA8P36Ph3za8MZ1Dy8sMROTrNxSBaswdwXuJaoCKEbNKj
	rEx/ut4dRsFIIv2XsTIIJVPDAwBnOdGw=
X-Gm-Gg: AZFdTZeGLW18jSngQvjcx7qdOKUaBQLfpQ5CF48qwNuIDVvx0rnHcleTgAr/rEKlFlO
	dA85E6s+V2XXC4W8S8UbPgPzkt3MubluwpDQcCztRO9rP6zZ7LcgUd2uEFLHN20zCYF/YBlRvoc
	HnPlW7eJumgWTQ2/i3Az1LK7tNP6vCOV1wl5ToCqg4x9OmRJqHUXU6Mkud9ktOCPzUDVpmx2YuB
	bvA08l9We8yG1Qpq5NX16qVUlJbomkR9O1xf7O9fl5j9xt+eNNHDAvuCTlS9NvHvCVb10s5MmZl
	/FGZJIfrrn1ktwIRrWpr9I98t/tfNCGvewMJPqrCoPUsWhAjdws026n59Z6zF+rnENPirYYmUHe
	B+Tzc6mZyx3FiQlZ2ZbI7T6Axi7PYIr1Sqo08EA==
X-Received: by 2002:a17:903:2391:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f1ba13d27emr119371315ad.18.1796674286806; Mon, 07 Dec 2026
 12:11:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com> <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
In-Reply-To: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Mon, 7 Dec 2026 21:10:00 +0100
X-Gm-Features: Aa3M54pHgiTKtxZ0j9TSYYUetKOSFmSCrDK3KWZGz_lnsHiaUR_Y9RvVBnQNllA
Message-ID: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: "alex@ghiti.fr" <alex@ghiti.fr>, Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
	"robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>, 
	"simona@ffwll.ch" <simona@ffwll.ch>, 
	"imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, 
	"mripard@kernel.org" <mripard@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
	"troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "palmer@dabbelt.com" <palmer@dabbelt.com>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, 
	"dlan@kernel.org" <dlan@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"airlied@gmail.com" <airlied@gmail.com>, 
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, 
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

El jue, 3 dic 2026 a las 18:15, Alessio Belle
(<Alessio.Belle@imgtec.com>) escribi=C3=B3:
> Is this Mesa version < 25.3.0 and if so, any particular reason for using =
that
> version (one that still has the -experimental tag)?

Honestly, I don't recall the exact Mesa version I had on my initial test
setup and I have since reinstalled the system, so I can't check it anymore.
I likely just wrote `imagination-experimental` out of habit. However, your
email got me looking into this and I ended up enabling the `imagination`
driver on Mesa 26.2.8 (most likely it wasn't enabled in my previous setup
either).

> Did you only do lower level testing like above, or also tried running com=
plex
> applications and possibly Vulkan CTS?
> Do you have a vulkaninfo --summary to share?

Initially I had only tested the low-level kernel bring-up path. After
enabling `-Dvulkan-drivers=3Dimagination` on Mesa 26.2.8 for riscv64, I ran
userspace tests on the board (with `powervr.exp_hw_support=3D1` on the kern=
el
side and `PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=3D1` in userspace).

I haven't run Vulkan CTS and Wayland WSI swapchain creation currently hits
a null-pointer dereference in Mesa, so I tested rendering using the
headless surface
extension. All benchmark scenes (vertex, texture, shading, effect2d,
desktop, cube,
clear) completed cleanly without GPU hangs:

`vulkaninfo --summary` device output:

  Devices:
  =3D=3D=3D=3D=3D=3D=3D=3D
  GPU0:
  apiVersion         =3D 1.2.354
  driverVersion      =3D 26.2.8
  vendorID           =3D 0x1010
  deviceID           =3D 0x36052182
  deviceType         =3D PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
  deviceName         =3D PowerVR B-Series BXE-2-32 MC1
  driverID           =3D DRIVER_ID_IMAGINATION_OPEN_SOURCE_MESA
  driverName         =3D Imagination open-source Mesa driver
  driverInfo         =3D Mesa 26.2.8
  conformanceVersion =3D 1.4.3.3

`vkmark --winsys headless --present-mode fifo` results:

  [vertex] device-local=3Dtrue: FPS: 162 FrameTime: 6.173 ms
  [vertex] device-local=3Dfalse: FPS: 163 FrameTime: 6.135 ms
  [texture] anisotropy=3D0: FPS: 164 FrameTime: 6.098 ms
  [texture] anisotropy=3D16: FPS: 163 FrameTime: 6.135 ms
  [shading] shading=3Dgouraud: FPS: 103 FrameTime: 9.709 ms
  [shading] shading=3Dblinn-phong-inf: FPS: 77 FrameTime: 12.987 ms
  [shading] shading=3Dphong: FPS: 55 FrameTime: 18.182 ms
  [shading] shading=3Dcel: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dedge: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dblur: FPS: 29 FrameTime: 34.483 ms
  [desktop] <default>: FPS: 56 FrameTime: 17.857 ms
  [cube] <default>: FPS: 344 FrameTime: 2.907 ms
  [clear] <default>: FPS: 848 FrameTime: 1.179 ms
  vkmark Score: 174

On a related note: would you be open to a kernel patch adding the
SpacemiT K1 GPU (BVNC 36.29.52.182) to `PVR_GPU_EXPERIMENTAL` in the
PowerVR DRM driver?
