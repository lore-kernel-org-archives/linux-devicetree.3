Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318911;
	b=fwMMWWuiSpCcNtdSS/mppkdzRnMoa6VWTan2kuDUw7jP1p/1A0unzYZzGTEFTXAgAsDi
	 zX4YoGC2PxEDRPLpNur99DhWa5DsHHc1sexBrUbDwIlrhFAQkewELQ1xrauJYaDte3ttl
	 MJp9DBHJBv/fM189ie3x8fKA6bu613kf03Bi7B8FCBpmeFkA5FE2sFEb/ERD+WtociOlr
	 t8r1Z2d5Akqbir5dPIIYIOvCab26jcJLT7CW8Lcu5EtZ6Ut2wJAnZ7R3DlYVIpAsGuwQF
	 lsX0hr/KRL9ASTQOn8cos71Jj88fgvnKwQwlZYgOv2fDP5o+wkr2DJC2a16r1D32OLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
	b=bTOOp23qUcJd54cBdar8fx0Sfd4NQ2kWUtkZMImUvR1zSGGZFnwze6hZxxi3bjuIiY7V
	 CnsFXb5uyvpzv92xMOT9FC5upPo9Jo1JZaT97WR+5qKsubhyj+I8geytoScCaWqccCtjZ
	 p3i1G+0oKnelLbt77CxWkyjaWbLDnUVYaxGjHgN8bB0IFzaNm61Xv5gR2Dwn97/oCkPX2
	 jVKxtXWdT8hMB6rU7jNs9xLNcaFQgYCKT0sHvCYdMG3c59TK5AfhzL8E5OBLq9p8YfrQS
	 rRFVCoQjYiS5XLhrqn3um68rFUkqwbrp7WViMYAWMKljhGok9zPy0Ai26kQy4e+5F6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lvg5Ww51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FC5606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FC5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lvg5Ww51
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso586138eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797318910; cv=none;
        d=google.com; s=arc-20260327;
        b=jrozWgs21LL8+o7H6/YW4sE2A8u8KuvuroJJcydONE9Ha7TewiPPvcu21NhEBiF/vK
         fgatWMSo9OXdbsNEX6pA2zxyTnq1lYzxyjCTpy+ZtRlaARLq0t/DpDTWln+mULcMpz2u
         g0UHPZD+nJFXglHv9r3W7p2uFXDfrqGj0cQmAkkkaRVdSdgwbwoy46VPm2AuKo3GOd0M
         fFQQrMYmF4NDTqrfxyvQOr9eAsrcrF/UMSomvw1AReuYkO582HzTqgfkcu/3TUuFISUF
         MjbvYbuWNZjJ8Vq7BLzEg5LAmnfDIlaJwgAlxY/XrtWxLJ3sT6rgmO1pSdaLCc7bqiDO
         Kv9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        fh=ewPaI5Ej9fig/zYCnVQhYwoOwvNdspqOFhlGECbLQyM=;
        b=FWcX9EPKRdD+6uo0IA94j4mu9AAgyBVV1R3njZMjGfy/MDLP7QUhInkb/Z3mGrDA6a
         qR1urDctJxf8UPCVxX5bwz+D8p8EfsRjiUTiZYqVvPAYI3HSbeaV23sy8BpkX2kbauZa
         uLCQGymVGjo7WA0PaRZLbswvLGumzwhuB1XOlLy83jmiByddpTVUsV5do7k/91d38uo3
         dpRH9P6MdoYieaSjz0Ss8No+go20yfplS+OnM/UEBUmKc3RDEBIDO2+SAAeD6UU+oL41
         Ky/PyT+GU2fxRx1S5y74oNjPgWOdTOfKAwGaAb4zRO+gt3v8wlM+IsVyhFWEPjzpeFhN
         MswA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318910; x=1797923710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        b=Lvg5Ww51wILcXCiVJVuN+k2mpKq128aK/cg0P+6eqpXm3bdcIwJ9b0Lcw5/C0yudcf
         s1MIiXodDx0nymN3ciBj/ujUDoSzLVKqRCr8aGzTayWkWx3zGpF4vcB/T7Fnsk+XYoaG
         KvNplMzRLRekeQWk2HTQFHNKSJG2U/btyPiLBn6YktD+TiC5/b/HxOgxhVPA/fNA+v6J
         nHYOYeTIJel265kARKtnGnzvVpFRaJqqY8B+csTRLueosgExS9DjdR0ILJ1ahnGrQyuk
         MDqLnjmRbhbIwPwbhaYMCqAcj3bjdq5uRZFZxkRUb+lHQn15Z4l253zcNhXX9cF5ZxAS
         iYKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318910; x=1797923710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kjLFD/Wv0PcDkMqvMRLzk0vydbnzYgVFwG+jJRRAq0=;
        b=esbowrpJr9P4HXORhkcV3DCe7erOJnVYFBzcC5q5B359x1MwS2DCaZVnxb1fb7Gv1L
         yG1fFcfUevxXW3Iq+gjE7Tqupvo8OzJ5i9OwcAqZ1cEynGdxGu2mftfFgCQDbZi1kiio
         13AfH0sin6JZa7RxHncqzbnuKSy/5ux4JPYYcYJh58IxXkYLQvtSjKb7Dvd2suxHXR6o
         jpjNeQSjbVkgbjzct1ZXj/eeo3FKbTZZwxxnKayrgMRX59kinps7oY30ygA9/wukcmR0
         Bs48aSfaiXzQMgFBx6jPW0aKKDdIdmaeaGzYX8wx+oLx8MTjWZ9GYH1zuP7iuk9jIMlN
         blLQ==
X-Forwarded-Encrypted: i=1; AL+hErFbOlWg+Y6JtjjFyxkePxJnxsw2dGV+edrxK8XwdkUwMUbWkYMHd8O//cLsaE8y0E0Z9E6o7lS16eE7@vger.kernel.org
X-Gm-Message-State: AB4q+uHPY4zPQiwB0X8bLRmuO14sIMZlt8+wECk9L78CLNwX69aVpqEn
	cUHr/wszDr4qEGR0VBJXhNNz+p8HG7XGax8Z9S+7EXHXKq0hgMB1ZwWoYdUf1/jnphueiopY7Dx
	nkI/rZPV3sO3BE3d8eUS8vxdGTzfoJVE=
X-Gm-Gg: AZFdTZeU/KYoeWeK2wOZf0GWbQzU/R6lGCfLLgl5oc1cIUnaHcFdMSG9yvYUE1GZHl2
	LvvZifioibLZzemY3pxOvP28kUmzthgHb+iIvgQzmNFEM62V6qk0gge6bMFbTma64M1NLOzhu+v
	z9zkcRMlf3Rh+Z8tr1PugGCivq74fwE2xG6BtG4hpI0uR4LIJGNuJbXMASZNTU4QqeBFxtLoZgt
	P2D/ExFb/77f5OCjrOYNqXcAz8tJpDeMzLtNE10YCE0dikBznaly6LcB3lHgKLigHyvMhYRncyY
	qB7YHVp0JGQ9LnWqaMxCCP35hs4iLzn1VnnqFWh67HxuR+CUgJ3hjNxUxMM1raZcB+6Q37YB1LM
	l8hLmJRdgszDr1Q29n7XJSixXMf59+BuVOPDNKP9xKmZu8GkFxe3ZzMjXrwiZxaIBaWcsGSRQ7P
	U5z8YFLxkrnsMoibdxXuBcWJwHTAx+Rg==
X-Received: by 2002:a05:693c:63db:10b0:38a:45de:f6d5 with SMTP id
 5a478bee46e88-38a45df008fmr462465eec.7.1797318909381; Mon, 14 Dec 2026
 23:15:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208124141.181932-1-clamor95@gmail.com> <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
 <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com> <ldapbrUUSQ2k7FLAg9SjaQ@nvidia.com>
In-Reply-To: <ldapbrUUSQ2k7FLAg9SjaQ@nvidia.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 15 Dec 2026 09:14:57 +0200
X-Gm-Features: Aa3M54oSkFSjNMEdGsa8RM2z96n1PREGgPJMw6WrjDjReJsX-ASZDfFo3Ba7JnU
Message-ID: <CAPVz0n2684PjMum3osNfA5wGeCs8_BiN2SAkCs5j5zZj5c2NGQ@mail.gmail.com>
Subject: Re: [PATCH v10 09/12] drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=B2=D1=82, 15 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:1=
1 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Friday, December 11, 2026 4:06=E2=80=AFPM Svyatoslav Ryhel wrote:
> > 11 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80. 08:27:03 G=
MT+02:00, Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> > >> Switch to using the atomic versions of the enable() and disable()
> > >> operations.
> > >>
> > >> This is required for RGB to acquire the next bridge state via atomic=
 state
> > >> access, which is not possible with the non-atomic functions. DSI, HD=
MI,
> > >> and SOR are also converted for consistency.
> > >>
> > >> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > >> ---
> > >>  drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
> > >>  drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
> > >>  drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
> > >>  drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++-------=
---
> > >>  4 files changed, 127 insertions(+), 44 deletions(-)
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi=
.c
> > >> index 6d6adc485e51e..7189180307014 100644
> > >> --- a/drivers/gpu/drm/tegra/dsi.c
> > >> +++ b/drivers/gpu/drm/tegra/dsi.c
> > >> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct t=
egra_output *output)
> > >>    return container_of(output, struct tegra_dsi, output);
> > >>  }
> > >>
> > >> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi=
 *dsi)
> > >> +static struct tegra_dsi_state *
> > >> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit=
 *state)
> > >>  {
> > >> -  return to_dsi_state(dsi->output.connector.state);
> > >> +  struct drm_connector_state *conn_state;
> > >> +
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->ou=
tput.connector);
> > >> +  if (!conn_state)
> > >> +          return NULL;
> > >> +
> > >> +  return to_dsi_state(conn_state);
> > >>  }
> > >
> > >tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already h=
as
> > >conn_state so it can just call to_dsi_state(conn_state) to get the
> > >struct tegra_dsi_state *.
> > >
> > >>
> > >>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned i=
nt offset)
> > >> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct t=
egra_dsi *dsi)
> > >>  }
> > >>
> > >>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int=
 pipe,
> > >> -                          const struct drm_display_mode *mode)
> > >> +                          const struct drm_display_mode *mode,
> > >> +                          struct drm_atomic_commit *comm_state)
> > >
> > >This can just take a struct tegra_dsi_state * instead of comm_state an=
d
> > >then converting it.
> > >
> > >>  {
> > >>    unsigned int hact, hsw, hbp, hfp, i, mul, div;
> > >>    struct tegra_dsi_state *state;
> > >> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi=
 *dsi, unsigned int pipe,
> > >>
> > >>    /* XXX: pass in state into this function? */
> > >
> > >This comment can then be removed
> > >
> > >>    if (dsi->master)
> > >> -          state =3D tegra_dsi_get_state(dsi->master);
> > >> +          state =3D tegra_dsi_get_state(dsi->master, comm_state);
> > >>    else
> > >> -          state =3D tegra_dsi_get_state(dsi);
> > >> +          state =3D tegra_dsi_get_state(dsi, comm_state);
> > >
> > >This code is currently explicitly fetching the master's DSI state if
> > >we're configuring the slave (which happens recursively by this functio=
n
> > >calling itself below). Therefore if we pass in the struct
> > >tegra_dsi_state * directly to this function, we can just get rid of th=
is
> > >if-else and use the passed-in state.
> > >
> >
> > Oh, you are right. Tbh this place was a bit obscure to me, thank you
> > for clarification. However, if case this is the only place which
> > should be adjusted and it does not cause functional regresions, may I
> > submit it as a followup?
>
> We missed the merge window (but I've had some discussion about merging
> TegraDRM patches mid-cycle, hopefully we can do that), so I think
> submitting a v11 won't slow anything down in this case.
>

I don't mind next since I have to use it for all my patches regardless.

> >
> > >>
> > >>    mul =3D state->mul;
> > >>    div =3D state->div;
> > >> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi=
 *dsi, unsigned int pipe,
> > >>    tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
> > >>
> > >>    if (dsi->slave) {
> > >> -          tegra_dsi_configure(dsi->slave, pipe, mode);
> > >> +          tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
> > >>
> > >>            /*
> > >>             * TODO: Support modes other than symmetrical left-right
> > >> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_d=
si *dsi)
> > >>            dev_err(dsi->dev, "failed to suspend: %d\n", err);
> > >>  }
> > >>
> > >> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *comm_stat=
e)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_dsi *dsi =3D to_dsi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    if (output->panel)
> > >>            drm_panel_disable(output->panel);
> > >>
> > >> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi =
*dsi)
> > >>    return 0;
> > >>  }
> > >>
> > >> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
> > >> +                               struct drm_atomic_commit *comm_state=
)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_dsi *dsi =3D to_dsi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_dsi_state *state;
> > >> +  struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >> +
> > >>    err =3D tegra_dsi_prepare(dsi);
> > >>    if (err < 0) {
> > >>            dev_err(dsi->dev, "failed to prepare: %d\n", err);
> > >> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_=
encoder *encoder)
> > >>    if (value & DSI_POWER_CONTROL_ENABLE)
> > >>            tegra_dsi_disable(dsi);
> > >>
> > >> -  state =3D tegra_dsi_get_state(dsi);
> > >> +  state =3D tegra_dsi_get_state(dsi, comm_state);
> > >>
> > >>    tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
> > >>
> > >> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_=
encoder *encoder)
> > >>    if (output->panel)
> > >>            drm_panel_prepare(output->panel);
> > >>
> > >> -  tegra_dsi_configure(dsi, dc->pipe, mode);
> > >> +  tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
> > >>
> > >>    /* enable display controller */
> > >>    value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> > >> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_ds=
i_encoder_funcs =3D {
> > >>  };
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_help=
er_funcs =3D {
> > >> -  .disable =3D tegra_dsi_encoder_disable,
> > >> -  .enable =3D tegra_dsi_encoder_enable,
> > >> +  .atomic_disable =3D tegra_dsi_encoder_disable,
> > >> +  .atomic_enable =3D tegra_dsi_encoder_enable,
> > >>    .atomic_check =3D tegra_dsi_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hd=
mi.c
> > >> index e8c4347f09e69..51f387c7efabd 100644
> > >> --- a/drivers/gpu/drm/tegra/hdmi.c
> > >> +++ b/drivers/gpu/drm/tegra/hdmi.c
> > >> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
> > >>    .mode_valid =3D tegra_hdmi_connector_mode_valid,
> > >>  };
> > >>
> > >> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
> > >> +                                 struct drm_atomic_commit *comm_sta=
te)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_hdmi *hdmi =3D to_hdmi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    tegra_hdmi_audio_lock(hdmi);
> > >>
> > >>    /*
> > >> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struc=
t drm_encoder *encoder)
> > >>            dev_err(hdmi->dev, "failed to suspend: %d\n", err);
> > >>  }
> > >>
> > >> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *comm_stat=
e)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_hdmi *hdmi =3D to_hdmi(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >>    unsigned int pulse_start, div82;
> > >> +  struct drm_connector *connector;
> > >> +  struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    int retries =3D 1000;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >> +
> > >>    err =3D host1x_client_resume(&hdmi->client);
> > >>    if (err < 0) {
> > >>            dev_err(hdmi->dev, "failed to resume: %d\n", err);
> > >> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_enc=
oder *encoder,
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_hel=
per_funcs =3D {
> > >> -  .disable =3D tegra_hdmi_encoder_disable,
> > >> -  .enable =3D tegra_hdmi_encoder_enable,
> > >> +  .atomic_disable =3D tegra_hdmi_encoder_disable,
> > >> +  .atomic_enable =3D tegra_hdmi_encoder_enable,
> > >>    .atomic_check =3D tegra_hdmi_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb=
.c
> > >> index 227a178f761bd..d48d498068ac8 100644
> > >> --- a/drivers/gpu/drm/tegra/rgb.c
> > >> +++ b/drivers/gpu/drm/tegra/rgb.c
> > >> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *d=
c,
> > >>            tegra_dc_writel(dc, table[i].value, table[i].offset);
> > >>  }
> > >>
> > >> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
> > >> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
> > >> +                                struct drm_atomic_commit *state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    struct tegra_rgb *rgb =3D to_rgb(output);
> > >> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct dr=
m_encoder *encoder)
> > >>    tegra_dc_commit(rgb->dc);
> > >>  }
> > >>
> > >> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
> > >> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
> > >> +                               struct drm_atomic_commit *state)
> > >>  {
> > >> -  struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted=
_mode;
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    struct tegra_rgb *rgb =3D to_rgb(output);
> > >> -  u32 value;
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct drm_display_mode *mode;
> > >> +  u32 bus_flags, value;
> > >> +
> > >> +  /* Get mode flags */
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(state, enc=
oder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(state, connecto=
r);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->c=
rtc);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>
> > >>    tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> > >>
> > >> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_=
encoder_funcs =3D {
> > >>  };
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_help=
er_funcs =3D {
> > >> -  .disable =3D tegra_rgb_encoder_disable,
> > >> -  .enable =3D tegra_rgb_encoder_enable,
> > >> +  .atomic_disable =3D tegra_rgb_encoder_disable,
> > >> +  .atomic_enable =3D tegra_rgb_encoder_enable,
> > >>    .atomic_check =3D tegra_rgb_encoder_atomic_check,
> > >>  };
> > >>
> > >> diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor=
.c
> > >> index ebac9068b670f..8a4d5e30ea286 100644
> > >> --- a/drivers/gpu/drm/tegra/sor.c
> > >> +++ b/drivers/gpu/drm/tegra/sor.c
> > >> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct=
 tegra_sor *sor)
> > >>    }
> > >>  }
> > >>
> > >> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
> > >> +                             struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    tegra_sor_audio_unprepare(sor);
> > >>    tegra_sor_hdmi_scdc_stop(sor);
> > >>
> > >> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct dr=
m_encoder *encoder)
> > >>    host1x_client_suspend(&sor->client);
> > >>  }
> > >>
> > >> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> > >> +                            struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >>    unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor_hdmi_settings *settings;
> > >> +  struct drm_connector_state *conn_state;
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_sor_state *state;
> > >>    struct drm_display_mode *mode;
> > >> +  struct tegra_dc *dc;
> > >>    unsigned long rate, pclk;
> > >>    unsigned int div, i;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> -  state =3D to_sor_state(output->connector.state);
> > >> -  mode =3D &encoder->crtc->state->adjusted_mode;
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  state =3D to_sor_state(conn_state);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>    pclk =3D mode->clock * 1000;
> > >>
> > >>    err =3D host1x_client_resume(&sor->client);
> > >> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm=
_encoder *encoder)
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers=
 =3D {
> > >> -  .disable =3D tegra_sor_hdmi_disable,
> > >> -  .enable =3D tegra_sor_hdmi_enable,
> > >> +  .atomic_disable =3D tegra_sor_hdmi_disable,
> > >> +  .atomic_enable =3D tegra_sor_hdmi_enable,
> > >>    .atomic_check =3D tegra_sor_encoder_atomic_check,
> > >>  };
> > >>
> > >> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
> > >> +                           struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_connector *connector;
> > >> +  struct tegra_dc *dc;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> +  connector =3D drm_atomic_get_old_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_old_connector_state(comm_state, con=
nector);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +
> > >>    if (output->panel)
> > >>            drm_panel_disable(output->panel);
> > >>
> > >> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_=
encoder *encoder)
> > >>    host1x_client_suspend(&sor->client);
> > >>  }
> > >>
> > >> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
> > >> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
> > >> +                          struct drm_atomic_commit *comm_state)
> > >>  {
> > >>    struct tegra_output *output =3D encoder_to_output(encoder);
> > >> -  struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > >>    struct tegra_sor *sor =3D to_sor(output);
> > >> +  struct drm_connector_state *conn_state;
> > >> +  struct drm_crtc_state *crtc_state;
> > >> +  struct drm_connector *connector;
> > >>    struct tegra_sor_config config;
> > >>    struct tegra_sor_state *state;
> > >>    struct drm_display_mode *mode;
> > >>    struct drm_display_info *info;
> > >> +  struct tegra_dc *dc;
> > >>    unsigned int i;
> > >>    u32 value;
> > >>    int err;
> > >>
> > >> -  state =3D to_sor_state(output->connector.state);
> > >> -  mode =3D &encoder->crtc->state->adjusted_mode;
> > >> +  connector =3D drm_atomic_get_new_connector_for_encoder(comm_state=
, encoder);
> > >> +  conn_state =3D drm_atomic_get_new_connector_state(comm_state, con=
nector);
> > >> +  crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_sta=
te->crtc);
> > >> +  dc =3D to_tegra_dc(conn_state->crtc);
> > >> +  state =3D to_sor_state(conn_state);
> > >> +  mode =3D &crtc_state->adjusted_mode;
> > >>    info =3D &output->connector.display_info;
> > >>
> > >>    err =3D host1x_client_resume(&sor->client);
> > >> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_enc=
oder *encoder)
> > >>  }
> > >>
> > >>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =
=3D {
> > >> -  .disable =3D tegra_sor_dp_disable,
> > >> -  .enable =3D tegra_sor_dp_enable,
> > >> +  .atomic_disable =3D tegra_sor_dp_disable,
> > >> +  .atomic_enable =3D tegra_sor_dp_enable,
> > >>    .atomic_check =3D tegra_sor_encoder_atomic_check,
> > >>  };
> > >>
> > >> --
> > >> 2.53.0
> > >>
> > >>
> > >
> > >
> > >
> > >
> >
>
>
>
>
