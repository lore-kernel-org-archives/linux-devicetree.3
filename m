Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635695;
	b=f5veXYAvCi8cVoEOfVZ2UaA19QzRjO1b16bwm4vYW4UO/sBQnbGBNZzx2u20yOQOYM75
	 n26Gi0INKKFjPBVu9o86CTXDy1SDf6EcrqWgduCJMUECvJChgs1uiAR8tL4CoC5z3F2Yt
	 Lc+0cw5wSThX4g5upN5CCXx7AeKKM47Cowi2yGjNf5RiAJmF7JaExqMYXKfN5X/Z6D1kf
	 rQsA8ky86m1xtbcALus0f0boRpkzJ84bTs48IlqE/zRizbLLjrBCjrynhUmaG+RJT/AKk
	 pczZDA8vV4nudT7gh4SA08A1vKAlNeAI7xlpS9dGBFEjgwo2f6nmvLgezarfuP6M2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uAmrHgmSJN2oFT40wnsKdaLAGsi5kZJC/SS02nZLl+4=;
	b=SkhmCTF+rEShNXTdC2AVT+loMTVUW5i0Ikv/t2rdJzt0LJRHqK0YD2dLcLlVfMwH1BJy
	 MJuggy4ldQQj3gUx35z5h5Tv2+R0Z1NAHP9iTBAbxUZXTiuZGIouv+YVt9DBJBWRrJoAd
	 8hcnjAOnVBIq1dGSvstU0EBXsiwHdMrpA69gSpOTErUgD0Oe2m5nuXBsvkSu/aFf44tG6
	 tgi7Tsvix+8KvWVxrhcpcrrZ2rG244fq5bjLOKNz5ckeMNuVA/qsxz3ruLg2B3Z7VeQIv
	 +fsZMzWISaMObndLyaLoZ8f7O3+3zdk5uLS37664W5TWbfMxKaNZyNtd/BlHHviq3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TkcHBrhl;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1169B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1169B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TkcHBrhl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1788367f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635692; x=1797240492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAmrHgmSJN2oFT40wnsKdaLAGsi5kZJC/SS02nZLl+4=;
        b=TkcHBrhllK0PHRhPuhKHCa9Gydzzt+ksKgHMJK7WngVM6Yz2yFzjF6PkY1lmQ/tAUL
         mYUGjB/2PP9qWZ7EIKyHSOXjiffYtcoHuPNXtcHcapQZKej2jn4vh2Csq48YAsfoj+a0
         Fo9g7oLo+7zHsIVbKUDtP838Cr/xBOyZN+J5uBHkmPICRTuAJzq51SMytxwbx5sL85k1
         PUx0+9FljLuCF+DzlX+qe0wgWudycwtRwLveN6R1nxhFQdGMsngSB7xBtdtSdoq9RhYp
         TENrHjFb2f9d0aVSGXBqD4Z6ONWZBMfMvZxAsG+9+u2AEq3oSHr6a0+bXmW/5NthtcL3
         EBPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635692; x=1797240492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAmrHgmSJN2oFT40wnsKdaLAGsi5kZJC/SS02nZLl+4=;
        b=J8+2hrx0tX+WmtrnTSGvrkuvfTnA9GvtBl5yzHWv6rkTxVN7C/NWlw6mbby6TQdICP
         f1gfIvyKNDv1iYppgJPg3Cy44Hq4HdpDViz9Qds/6xSR/fYodHAgPGb4oyXqbf5iI1If
         X+P/PJuoubDScAlvJilDC+DY3kZLbMLXkRfAB42C10uAvePMyF45esB+4wd+6WWtV7HB
         DCvoWvfUS/VrRn0ur9UAxkk8Hci5LtP/E8R2Ozg1EoEqZ2BXSEaB27CmbV/1z0x3hbQX
         PJVy13m/mJ/I6BfEn4ywEr1EcRPMw6Yuu4wPrNYe1MYqGVBAQJKpVyDPFCvLPTEjnW62
         aHnQ==
X-Forwarded-Encrypted: i=1; AL+hErHAfSKuE28Td3LvQla2qqF8rpU3hcU43VasNkj2PFJAsIpmhZ7IYNFxCm0YMtP2WHfkVn3sv/YwUe0k@vger.kernel.org
X-Gm-Message-State: AB4q+uGxsalTUrGisi9qgmakJv3uUs6Svg/c51b8GlOUfVbGMf4eK1kH
	NeRnaPS7XEP5m4EIu4xaSB8baJWRwc0+4RksvDsq0L8jUjPgx2QzemWdRIFg+Yokyww=
X-Gm-Gg: AZFdTZfndYJpG9pv51o9v+c4ZAk52xO06fO3tBlA4TGtILaP2Mb03jspCwtTza24m1u
	K/2czBKjVKUb6EF50j1LVCTYU5WvKWtulA7Vqnw/PrtKB5Mp1obeYGAphAnJ9YNygy7pQCzKXMh
	jdPG5wcZstty3Htq7kZEXBfdqKbx7cEp2vFQz/wTKLCSKTs6WYlmINljmSbnPqqiGcZ1SboUdEK
	PR2COFKPwFLC2bxwgUxxAvkJO2tdNGvNScyxzuQtMN7aUyYD41bMAAdrSau2PJJH/5oF70H5lKO
	DBXRjxb0IxdYxcrmeSwexmwP3i2NYQF2/7nARXmBxWY+XDeG/etsot1sDAHkzDgHj4vgN1qrN+e
	70jJkRNOKXvZ66ul77IbwN9ePtaZOupWnfUEo344RJ6Tbeie5BtEL3l0lJk+mhT+DxbiQhZg3bO
	LKwBdZlclGea0VmYIv+QHcnnXMEOmj8cGoiqTX+UPYisHB4+G2bl3YNeVQ2NLk6ofygg3UK/f/W
	kfUzM3A8izq96TEQShBl9nrwgAG8/tuJ5XhoA6mOpUvNdp8YCMaWuVIT46s063/hW4ubl9BmG+i
	ku1IJoUE9oSz9dLP3nN2g4tblNTL1kQMTMKF1WT6DbtrqFcaWzkGb9K0W2q1wi7uhog7VxIsKXr
	WVFYPu3Ukjw==
X-Received: by 2002:a05:6000:1a8f:b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4d1e291c267mr22551420f8f.5.1796635692553;
        Mon, 07 Dec 2026 01:28:12 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:28:12 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 0/2] drm/panel: simple: Add Youritech ET050WV05 5" LVDS panel
Date: Mon,  7 Dec 2026 10:27:54 +0100
Message-ID: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <Message-ID-deines-v1-0/2-Cover-Letters>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series adds Device Tree binding and panel-simple driver support for
the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel, along with
the Shenzhen Youritech vendor prefix.

The panel has been tested on bytesatwork hardware.

Changes in v2:
- Fix accidental detachment of .connector_type from mchp_ac69t88a in
  panel-simple.c and place the new panel descriptor in alphabetical order.

Frank Obergfell (1):
  dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel

Stephan Dünner (1):
  drm/panel: simple: Add Youritech ET050WV05 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 31 +++++++++++++++++++
 3 files changed, 35 insertions(+)

-- 
2.47.3

