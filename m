Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697254;
	b=y1EZZGHIkYCmhOlakeDgentlvLudFku9fgKENZ/ro8RaD9JZhh3RPq8jivA0GdD4Szwk
	 aoqc2PzJDvgfABD/8g22UNu931wwcnIXogVKujVCUjSYHoub/Ltj7QVcPI4nGHZOHEGqF
	 dzfy267AVcFK6LCdoLaLvb+9rF18LZ1yw/N0wPBOhyGfF+04mt5ckWQxOopUppRIu9Mvl
	 9FmCDnasj2zyJSwBPECHAjXArPd+mbu5CGuwopxE3m9ltamIGhSEdUsEVDa2YO2OLshBl
	 p8Q1cSHW+z/KdDi4pbwHrdMYV7dY6UIWIF7+jRDe0RO1bhyaC565Ud6eUjZIdGygUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RnySp4uabV0zV3qTnSWKc6lLHPG0SjoP6pcYar6lqtE=;
	b=102F0BlOF1f8YDHJ5aJCOrWRPtqi7CS29WiNP6kIOF0uHUwNTxeONFuyzAmYkiL/CA85
	 Zn8R5cVH8H86bYLBk4fRtUOO8ODAL8R4R+5j9hWS1loezHCOXrLHLuuf1wX0qv+crQyCf
	 LPLhVLCMP3/wSdQ7E58nifZABIV3rWZCcFHhx3rmRzKoEQHRyY+73sq1cxorrVMO7BtMv
	 nKgj6qsy1TsZPpC6uqzaxKoIfpW5IwDeIKuKklwGYVtziDeLCDBa+T41RpZxT87UEFLFX
	 uRLPK7mzhkD6BgCvVp+m3NXrxoDH8V43Aro+lEdVyvKI39O5gyXmpPrfgKiIIRcH/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbhpeaC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCBB606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbhpeaC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA10D1F00936;
	Tue,  8 Dec 2026 02:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697254;
	bh=RnySp4uabV0zV3qTnSWKc6lLHPG0SjoP6pcYar6lqtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VbhpeaC1aJP2+CvBvYSchk+EWaPKpp5lgBDGcVLqQ9ousZNR5W271aNYSKeHvq72s
	 vacc5KETeiqRTRbzfHcMvOSrYjE1W4W++lOHIslAfLilyoyVlwjqx8HnTae2TbP935
	 h7Ts/UPQok8rWLEHEI3M3hFBWFlSXgJ/+sKb7rqrtRi2uDfYp8eYAF5HMSKEaIFiiP
	 0WVDC8NAzuDajLwNVt9yNZcmvKGfssDtmNQDu4lIl+vtd4eH/WOE4JgKG1Z29vsAa5
	 NgmPHy8+7Ud9y4p5qt88gH1RnSalpB0iAX67b8HgMe8EEaX9rBu7ft2n4PRYxvDpiC
	 wt/9VFbYMrzUw==
Message-ID: <sashiko-outbox-255645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/11] docs: iio: add documentation for the admv1355
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-11-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-11-4d025b50725c@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:34:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] docs: iio: admv1355: wrong firmware upload error name busy vs
  device-busy
- [Low] docs: iio: admv1355: overstated claim that any failed upload
  unloads LUT
- [Low] docs: iio: admv1355: Channels Parent column lists labels not
  prefixes
- [Low] docs: iio: admv1355: examples race preset write with async LUT
  upload
--

commit 5bfee514b07d349107ce961e0f2b2490d6ada28d
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

docs: iio: add documentation for the admv1355 driver

This commit adds Sphinx documentation for the ADMV1355 driver, covering
its IIO channels, input and RF output attributes, lookup table firmware
formats, and usage examples, and registers the file in the IIO index and
MAINTAINERS.

> diff --git a/Documentation/iio/admv1355.rst b/Documentation/iio/admv1355.=
rst
> new file mode 100644
> index 0000000000000..1bc1dc3ad070e
> --- /dev/null
> +++ b/Documentation/iio/admv1355.rst
> @@ -0,0 +1,547 @@

[ ... ]

> +Each channel is identified by a label, and child channels report their p=
arent
> +channel through the ``parent`` attribute.
> +
> +.. flat-table::
> +   :header-rows: 1
> +
> +   * - Channel
> +     - Label
> +     - Parent
> +     - Description

[ ... ]

> +   * - ``in_altvoltage0_i``, ``in_altvoltage0_q``
> +     - ``lo_i``, ``lo_q``
> +     - ``lo``
> +     - I and Q paths of the doubled LO driving the mixer.
> +
> +   * - ``in_altvoltage1``
> +     - ``if_complex``
> +     -
> +     - IF input signal chain. Not present with the baseband input. See
> +       `Inputs`_.
> +
> +   * - ``in_altvoltage1_i``, ``in_altvoltage1_q``
> +     - ``if_i``, ``if_q``
> +     - ``if_complex``
> +     - IF fine-adjust attenuators DSAI and DSAQ.

[Severity: Low]
Should the Parent column list the sysfs channel name prefixes
(in_altvoltage0 and in_altvoltage1) instead of the channel labels (lo and
if_complex)?

iio_read_channel_parent() emits the parent channel's sysfs prefix via
__iio_chan_prefix_emit(), as specified in
Documentation/ABI/testing/sysfs-bus-iio, so userspace reading the parent
attribute will see in_altvoltage0 and in_altvoltage1 rather than the
labels.

[ ... ]

> +An upload writes the LUT entries and stores the LUT configuration, appli=
ed when
> +the LUT gets enabled through its preset. Uploading is rejected while the=
 LUT is
> +enabled, with the ``busy`` upload error. If the upload fails, the LUT is=
 left
> +unloaded.

[Severity: Low]
Is the upload error string "device-busy" rather than "busy"?

admv1355_filter_fwu_prepare() and admv1355_gain_fwu_prepare() return
FW_UPLOAD_ERR_BUSY, which fw_upload_err_str() maps to "device-busy" in
/sys/class/firmware/.../error.

[Severity: Low]
Does any failed upload leave a previously loaded LUT unloaded?

admv1355_filter_fwu_prepare() and admv1355_gain_fwu_prepare() return
busy, size, and header/CRC errors without clearing filter_lut_loaded or
gain_lut_loaded, and the write callbacks only clear them right before
SPI writes start.  Only a failure during SPI programming unloads a LUT.

[ ... ]

> +Load it, then enable the gain LUT:
> +
> +.. code-block:: bash
> +
> +  echo 1 > /sys/class/firmware/iio\:device0\:hardwaregain_lut/loading
> +  cat admv1355-gain.bin > /sys/class/firmware/iio\:device0\:hardwaregain=
_lut/data
> +  echo 0 > /sys/class/firmware/iio\:device0\:hardwaregain_lut/loading
> +  echo 0 > /sys/bus/iio/devices/iio\:device0/out_altvoltage0_hardwaregai=
n_preset

[ ... ]

> +Load it, enable the filter LUT with the upper sideband entries of page 0=
, then
> +switch to the lower sideband entries of page 1:
> +
> +.. code-block:: bash
> +
> +  echo 1 > /sys/class/firmware/iio\:device0\:filter_lut/loading
> +  cat admv1355-filter.bin > /sys/class/firmware/iio\:device0\:filter_lut=
/data
> +  echo 0 > /sys/class/firmware/iio\:device0\:filter_lut/loading
> +  echo 0 > /sys/bus/iio/devices/iio\:device0/filter_preset
> +  echo 32 > /sys/bus/iio/devices/iio\:device0/filter_preset

[Severity: Low]
Can writing the preset attribute right after echoing 0 to loading race
with the asynchronous firmware upload?

Writing 0 to loading calls fw_upload_start(), which queues
fw_upload_main() on system_long_wq and returns immediately before the
driver's prepare and write callbacks run.

In a script, the preset write can run before admv1355_gain_fwu_write()
or admv1355_filter_fwu_write() finishes, failing with -ENODATA on an
initial load (or re-enabling the old LUT and failing a reload with
device-busy).

The examples should wait for the upload status attribute to return to
idle before writing the preset attribute.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D11
