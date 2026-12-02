Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213164;
	b=PqAwkpDlykdzrVg6KXT9vupQcm7XglC3WUYutJoUdzyv/wBXUlNskl342jpuujKrnwtQ
	 U5bX8vQtPRh1rWxxAPe5CFJoEEn+t+9kN72EsYi8rI7fzv2icPMGCDSNaPPIiYAzA/mEF
	 Zi3V/Eh9ZVlNgubLCZgD3BClOvaQww6mKLePN0kQQdTxt1geg6XVusSkiqQBQhB++2Lai
	 PnznlNkmHkQuC2wTscxrybOSY/M5sd8wOzS8/cT7tdUvuRph1RqB1Gx+K/kGvYtky4slj
	 Y3ydSuOiYPOElAAoTb6e/vy6uUE/fo4G6CFChq3zjY+88VvksQC17ThHimHilxSw51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213164;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B6mYu19Q8xTJSfWY4n0xIj+d2BOh/cFo3grejNXlgtI=;
	b=MB2988EHzurIh5XorzWZZSXV+Oz6Hv3roRe6i7x2R+w4N5BNJZq1ENVV1L73MIvjsX8+
	 qkMYcoVrpafq+RQr810SKndukKTO+mMEygjAb76UeGqjigBaAqUQujVIWEpeD6UqMBBl8
	 nyaTuoluoiKGjlssQk+wLU4k45C3cxmtyhEtYQadgznHlQ+j9LUUUogkLJTxl919+WpYV
	 iDLTqCITwKICLzGf8SM0yPrgSw7sady0TPKyspSQfkS0TzAZa5jyjtVGXuO4UGkKPYD3t
	 tKOTUpXHecEi7UsRaxCsfhd92LQgnp55NPsfpxQvkimBdqaCIbhs/trE1+72wM6iTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WV+v1S/B";
	arc=none smtp.remote-ip=91.218.175.69
Received: from mta0.migadu.com (out-69.mta0.migadu.com [91.218.175.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD606606A33E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD606606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WV+v1S/B
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VwRWmv3gD3X8VNZvVOx1TMgAqcjTg1vwCpi4SPDftBg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796213162; v=1; x=1796817962;
 b=WV+v1S/BIviAVUbZvzd+N0Rwu1Z6A0i3HysnF/AluFv7I9uRTr+xYv/JJugzkM4YRhKUmyqT
 21BJkMYUbUQg2VLObTGRK2UAyIa7B3SgCwJxGEO+MCgqAKvKILSWnGBM79seBwHjuTqObxYHKMl
 HPYZFDgzBsV5Upfu3+VksoJk=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0b01119e1f5e2393;
	Wed, 02 Dec 2026 12:06:01 +0000
X-Mizu-Trace-ID: 0b01119e1f5e2393
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 12:05:52 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH 0/2] iio: chemical: Add driver and bindings for acd10
Message-ID: <20261202120552.GA687317@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1795326744.git.akhilesh.patil@linux.dev>
 <awQHSgDkBlsOyuPP@ashevche-desk.local>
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
In-Reply-To: <awQHSgDkBlsOyuPP@ashevche-desk.local>

On Mon, Nov 23, 2026 at 11:28:42AM +0200, Andy Shevchenko wrote:
> On Sun, Nov 22, 2026 at 06:30:43AM +0000, Akhilesh Patil wrote:
> > This patch series adds support for Aosong ASAIR acd10 CO2 (Carbon
> > dioxide) sensor driver in IIO subsystem. 
> 
> There is no answer to the question "Why a brand new driver?"

Sure. Will add a section describing it in v2 patch series.

> 
> > Patch 1: Adds bindings for this hardware
> > Patch 2: Adds driver code for acd10 under drivers/iio/chemical
> > 
> > Quick overview of acd10: 
> > - This is CO2 sensor based on NDIR technology.
> > - Can measure CO2 concentration up to 5000ppm
> > - Supports serial interface over UART with 1200 baud rate. 
> > 
> > Datasheet: https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> > 
> > Protocol: 
> > acd10 defines 4 types of UART frames - read co2, get software version,
> > get instrument number and set single point calibration.
> > Frame format: fixed header, length of data, command code, Actual data,
> > checksum. Response from the sensor follows same format. 
> > Total length of each tx and rx frame for 4 commands is fixed and defined in
> > the datasheet. Driver uses this information to write and read from
> > sensor for each command over serdev interface.
> > 
> > Testing: 
> > Driver is tested on Texas Instruments am62x sk board with sensor
> > connected on UART5 on 40pin IO expander. Additional 3.3 to 5v
> > bidirectional logic translator is used to interface with 3.3v IOs of
> > am62x. Values are read using iio sysfs interface. Also I have blown into
> > the sensor to observe sensor output increase due to CO2 in my exhale.
> > Waveforms for read co2, get sw rev and get ins num commands are
> > validated on logic analyzer. 
> > 
> > Slight deviation from datasheet: 
> > For command get software version, datasheet mentions frame length of 16
> > bytes including D11 reserved, however it is observed that sensor sends
> > 15 bytes with length field 0xb (11 bytes of data), but actual data is 10
> > bytes. Hence, this is handled in the driver.
> > 
> > Driver supports reading co2, getting sw version and instrument number.
> > Single point calibration and preheat implementation is left for
> > future contributions.
> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
